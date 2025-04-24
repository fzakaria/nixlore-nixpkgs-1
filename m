From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woob: fix build by adding rich to pythonRelaxDeps
Date: Thu, 24 Apr 2025 01:36:34 +0000
Message-ID: <401249.c2825939666@nixpkgs.nixlore.dev>
In-Reply-To: <401249@nixpkgs.nixlore.dev>
References: <401249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401249#issuecomment-2825939666
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble reliably reproducing the issue with the woob CLI. I might have gotten the same error once, but if so I've since lost it in console scrollback, and further attempts (including after deleting `~/.local/share/woob`) have printed out the expected help message.

```
[nix-shell:~/.cache/nixpkgs-review/pr-401249]$ woob video --help
Usage: woob [-dqv] [-b backends] [-cnfs] [command [arguments..]]
       woob [--help] [--version]

Console application allowing to search for videos on various websites, play
and download them and get information.

Video Commands:
    debug
    download ID [FILENAME]
    info ID [ID2 [...]]
    nsfw [on | off]
    play ID
    playlist cmd [args]
    search PATTERN

Woob Commands:
    storage [ACTION] [BACKEND_NAME]
    cd [PATH]
    backends [ACTION] [BACKEND_NAME]...
    count [NUMBER | off]
    quit
    logging [LEVEL]
    condition [EXPRESSION | off]
    select [FIELD_NAME]... | "$direct" | "$full"
    ls [-d] [-U] [PATH]
    formatter [list | FORMATTER [COMMAND] | option OPTION_NAME [on | off]]

Options:
  --version             show program's version number and exit
  -h, --help            show this help message and exit
  -b BACKENDS, --backends=BACKENDS
                        what backend(s) to enable (comma separated)
  -e EXCLUDE_BACKENDS, --exclude-backends=EXCLUDE_BACKENDS
                        what backend(s) to exclude (comma separated)
  -I, --insecure        do not validate SSL
  --nss                 Use NSS instead of OpenSSL
  --force-ipv4          Force IPv4
  --force-ipv6          Force IPv6
  --auto-update         Automatically check for updates when a bug in a module
                        is encountered

  Logging Options:
    -d, --debug         display debug messages. Set up it twice to more
                        verbosity
    -q, --quiet         display only error messages
    -v, --verbose       display info messages
    --logging-file=LOGGING_FILE
                        file to save logs
    -a, --save-responses
                        save every response
    --export-session    log browser session cookies after login

  Results Options:
    -c CONDITION, --condition=CONDITION
                        filter result items to display given a boolean
                        expression. See CONDITION section for the syntax
    -n COUNT, --count=COUNT
                        limit number of results (from each backends)
    -s SELECT, --select=SELECT
                        select result item keys to display (comma separated)

  Formatting Options:
    -f FORMATTER, --formatter=FORMATTER
                        select output formatter (csv, htmltable, json,
                        json_line, multiline, simple, table, video_list)
    --no-header         do not display header
    --no-keys           do not display item keys
    -O OUTFILE, --outfile=OUTFILE
                        file to export result

[nix-shell:~/.cache/nixpkgs-review/pr-401249]$ 
```
