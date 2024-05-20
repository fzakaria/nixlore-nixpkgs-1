From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-option` needs rewriting
Date: Mon, 20 May 2024 08:36:26 +0000
Message-ID: <293543.c2119955066@nixpkgs.nixlore.dev>
In-Reply-To: <293543@nixpkgs.nixlore.dev>
References: <293543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293543#issuecomment-2119955066
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FireyFly wrote this draft that still needs `-r` implemented, but not much else is missing from it:
```nix
{ nixos ? import <nixpkgs/nixos> {}
# list representing a nixos option path (e.g. ['console' 'enable']), or a
# prefix of such a path (e.g. ['console']), or a string representing the same
# (e.g. 'console.enable')
, path
# whether to recurse down the config attrset and show each set value instead
, recursive ? false
}:

let
  inherit (nixos.pkgs) lib;

  path' = if lib.isString path
          then (if path == "" then [] else readOption path)
          else path;

  # helper that maps `f` on subsequences starting when `predStart x` and
  # ending when `predEnd x`
  mapSubsequence = predStart: predEnd: f: list:
    let
      empty = { result = []; active = []; };
      op = { result, active }: x:
        if predStart x && predEnd x
          then { result = result ++ active ++ f [x]; active = []; }
        else if predStart x
          then { result = result ++ active; active = [x]; }
        else if predEnd x
          then { result = result ++ f (active ++ [x]); active = []; }
        else
          { inherit result; active = active ++ [x]; };

      res = lib.foldl op empty list;
    in
      res.result ++ res.active;

  # tries to invert showOption, taking a written-out option name and splitting
  # it into its parts, with support for dots inside quotation marks for e.g.
  # filepaths (no other attempts to unescape currently)
  readOption = str:
    let
      handleString = parts:
        lib.pipe parts [
          (lib.concatStringsSep ".")
          lib.stringToCharacters
          (lib.filter (c: c != "\""))
          lib.concatStrings
          lib.singleton
        ];
    in
      mapSubsequence
        (lib.hasPrefix "\"")
        (lib.hasSuffix "\"")
        handleString
        (lib.splitString "." str);

  errorString = "^[[1;31m«error»^[[m";

  toPrettyMultiline = lib.generators.toPretty { multiline = true; };
  toPrettyOneline = lib.generators.toPretty { multiline = false; };

  toPretty = x:
    if lib.isList x && lib.length x == 1
    then toPrettyOneline x
    else toPrettyMultiline x;

  safeToPretty = x:
    let e = builtins.tryEval (toPretty x);
    in if e.success then e.value else errorString;

  optionAttrNames = x: lib.filter (x: x != "_module") (lib.attrNames x);

  # like mapAttrsRecursiveCond but handling errors in the attrset tree as leaf
  # nodes (which means `f` is expected to handle shallow errors)
  safeMapAttrsRecursiveCond = cond: f: set:
    let recurse = path:
      lib.mapAttrs (name: value:
        let e = builtins.tryEval value;
            path' = path ++ [ name ];
        in if e.success && lib.isAttrs value && cond value
           then recurse path' value
           else f path' value);
    in recurse [] set;

  ## full, non-recursive mode: print an option from `options`
  renderAttrs = attrs:
    "This attribute set contains:\n${lib.concatStringsSep "\n" (optionAttrNames attrs)}";

  renderOption = option: ''
    Value:
    ${toPretty option.value}

    Default:
    ${toPretty option.default}

    Type:
    ${option.type.description}
    ${
      if option ? example
      then ''
        Example:
        ${toPretty option.example}
      ''
      else ""
    }
    Description:
    ${toPretty option.description}

    Declared by:
    ${toPretty option.declarations}

    Defined by:
    ${toPretty option.files}'';

  renderFull = entry:
    if lib.isOption entry
      then renderOption entry
    else if lib.isAttrs entry
      then renderAttrs entry
    else if lib.hasAttrByPath path' nixos.options
      then "Found neither an attrset nor option at option path '${lib.showOption path'}'"
    else
      "Couldn't resolve option path '${lib.showOption path'}'";

  ## recursive mode: print paths and values from `config`
  renderRecursive = config:
    let
      renderShort = n: v: "${lib.showOption (path' ++ n)} = ${safeToPretty v};";
      mapAttrsRecursive' = safeMapAttrsRecursiveCond (x: !lib.isDerivation x) renderShort;
      lines = if lib.isAttrs config
              then lib.collect lib.isString (mapAttrsRecursive' config)
              else [ (renderShort [] config) ];
    in
      if lib.hasAttrByPath path' nixos.config
      then lib.concatStringsSep "\n" lines
      else "Couldn't resolve config path '${lib.showOption path'}'";

in
  if recursive
  then renderRecursive (lib.attrByPath path' null nixos.config)
  else renderFull (lib.attrByPath path' null nixos.options)
```
