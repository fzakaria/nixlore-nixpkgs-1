From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghost-cli: init at 1.26.1
Date: Sun, 22 Dec 2024 11:05:14 +0000
Message-ID: <366378.r2519601534@nixpkgs.nixlore.dev>
In-Reply-To: <366378@nixpkgs.nixlore.dev>
References: <366378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366378#pullrequestreview-2519601534
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

You can also add a version test:
```nix
  passthru.tests = {
    version = testers.testVersion {
      package = ghost-cli;
    };
  };
```
LGTM

Manual tests
```sh
[nix-shell:~/.cache/nixpkgs-review/pr-366378]$ ghost
No command specified. Run `ghost help` for usage

[nix-shell:~/.cache/nixpkgs-review/pr-366378]$ ghost --version

Love open source? We’re hiring JavaScript Engineers to work on Ghost full-time.
https://careers.ghost.org


Ghost-CLI version: 1.26.1

[nix-shell:~/.cache/nixpkgs-review/pr-366378]$ ghost help
ghost [command]

Commands:
  ghost backup                 Backup content & files
  ghost buster                 Who ya gonna call? (Runs `yarn cache clean`)
  ghost check-update           Check if an update is available for a Ghost installation
  ghost config [key] [value]   View or edit Ghost configuration
  ghost doctor [categories..]  Check the system for any potential hiccups when installing/updating Ghost
  ghost export file            Export content from a blog
  ghost import [file]          Import a Ghost export
  ghost install [version]      Install a brand new instance of Ghost
  ghost log [name]             View the logs of a Ghost instance
  ghost ls                     View running ghost processes
  ghost migrate                Run system migrations on a Ghost instance
  ghost restart                Restart the Ghost instance
  ghost run                    Run a Ghost instance directly (used by process managers and for debugging)
  ghost setup [stages..]       Setup an installation of Ghost (after it is installed)
  ghost start [name]           Start an instance of Ghost
  ghost stop [name]            Stops an instance of Ghost
  ghost uninstall              Remove a Ghost instance and any related configuration files
  ghost update [version]       Update a Ghost instance
  ghost version                Prints out Ghost-CLI version (and Ghost version if one exists)

Global Options:
      --help         Show help                                                                            [boolean]
  -d, --dir          Folder to run command in
  -D, --development  Run in development mode                                                              [boolean]
  -V, --verbose      Enable verbose output                                                                [boolean]
      --prompt       [--no-prompt] Allow/Disallow UI prompting                            [boolean] [default: true]
      --color        [--no-color] Allow/Disallow colorful logging                         [boolean] [default: true]
      --auto         Automatically run as much as possible                               [boolean] [default: false]

For more information, see our docs at https://ghost.org/docs/ghost-cli/
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 366378`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- ghost-cli

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
