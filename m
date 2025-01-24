From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Fri, 24 Jan 2025 16:25:40 +0000
Message-ID: <287923.c2612921613@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2612921613
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to parse the `qBittorrent.conf` file and turn it into an attribute set.

My solution was to turn the transform the ini into a TOML file, as there is a builtin `fromTOML` function in nix. It seems to function well and almost all of the lines of the config, that was posted by sajenim, are parsed correctly. The only line giving issues atm, as far as I can see is `AutoDownloader\SmartEpisodeFilter=s(\\d+)e(\\d+), (\\d+)x(\\d+), "(\\d{4}[.\\-]\\d{1,2}[.\\-]\\d{1,2})", "(\\d{1,2}[.\\-]\\d{1,2}[.\\-]\\d{4})"`

Here is the proof of concept:
```
let
  lib = import <nixpkgs/lib>;

  # Reads the config file and turns it into a list of lines
  #
  # Empty lines are removed.
  readQbitConf = path: let
    iniFile = builtins.readFile path;
    lines = lib.strings.splitString "\n" iniFile;
    nonEmpty = lib.filter (line: line != "") lines;
  in
    nonEmpty;

  # Adds the blockname to subsequent lines and removes blocks
  #
  # So:
  # [
  # "[Application]"
  # "FileLogger\\Age=1"
  # "FileLogger\\Backup=true"
  # ]
  # Becomes:
  # [
  # "Application\\FileLogger\\Age=1"
  # "Application\\FileLogger\\Backup=true"
  # ]
  addBlockName = lines: let
    isBlock = line:
      builtins.match "^\\[.*]$" line != null;

    getBlockName = line:
      builtins.substring 1 (builtins.stringLength line - 2) line;

    accumulateBlockNames = acc: line:
      if isBlock line
      then {
        currBlock = getBlockName line;
        outLines = acc.outLines;
      }
      else {
        currBlock = acc.currBlock;
        outLines = acc.outLines ++ ["${acc.currBlock}\\${line}"];
      };

    initialAcc = {
      currBlock = "";
      outLines = [];
    };

    blockLines = lib.foldl accumulateBlockNames initialAcc lines;
    flatBlockLines = lib.flatten blockLines.outLines;
  in
    flatBlockLines;

  # Transforms ini key to TOML key and converts TOML non-compliant values into
  # literal strings
  #
  # The qBittorrent config contains values that are not available in TOML. This
  # function turns any values that are not either digits only, true or false into
  # literal strings.
  #
  # So:
  # [
  # "Application\\FileLogger\\Age=1"
  # "Application\\FileLogger\\Backup=true"
  # "Application\\FileLogger\\Path=/app/qBittorrent/data/logs"
  # ]
  # Becomes:
  # [
  # "Application.FileLogger.Age=1"
  # "Application.FileLogger.Backup=true"
  # "Application.FileLogger.Path='/app/qBittorrent/data/logs'"
  # ] 
  formatLines = lines: let
    addDots = line:
      builtins.replaceStrings ["\\"] ["."] line;

    isAcceptedType = value:
      builtins.match "^[[:digit:]]+$|^true$|^false$" value != null;

    correctType = value:
      if isAcceptedType value
      then value
      else "'${value}'";

    correctValueTypes = line: let
      splitKeyValue = builtins.match "(.*)=(.*)" line;
      key = builtins.head splitKeyValue;
      value = builtins.tail splitKeyValue;
      correctValue = correctType (builtins.toString value);
    in "${key}=${correctValue}";

    formatLine = line: let
      dotted = addDots line;
      correctedTypes = correctValueTypes dotted;
    in
      correctedTypes;

    formattedLines = builtins.map formatLine lines;
  in
    formattedLines;

  # Parse a qBittorrent config and convert it to an attribute set
  #
  # This function transforms the qBittorrent ini format into a TOML format.
  # After it is turned into a TOML format it can be converted to an attribute
  # set by leveraging the builtins.fromTOML function.
  parseQbitConf = path: let
    qbitConf = readQbitConf path;
    blockLines = addBlockName qbitConf;
    processedLines = formatLines blockLines;
    tomlFile = lib.concatStringsSep "\n" processedLines;
    parsedToml = builtins.fromTOML tomlFile;
  in
    parsedToml;
in
  parseQbitConf ./qBittorrent.conf
```
It is the first piece of nix code that I wrote, aside from my configuration file, so any pointers are appreciated :).

Another, maybe simpler option, would be to introduce a dependency to another program/language to make the conversion to TOML a bit easier and more compact.
