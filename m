From: "awebeer256" <awebeer256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/starship: doesn't put binary in PATH
Date: Mon, 10 Feb 2025 04:30:23 +0000
Message-ID: <380540.c2646894349@nixpkgs.nixlore.dev>
In-Reply-To: <380540@nixpkgs.nixlore.dev>
References: <380540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380540#issuecomment-2646894349
X-GitHub-Login: awebeer256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pretty strongly disagree. Look at everything else the binary can do:
```
$ starship --help
The cross-shell prompt for astronauts. ☄🌌

Usage: starship <COMMAND>

Commands:
  bug-report    Create a pre-populated GitHub issue with information about your configuration
  completions   Generate starship shell completions for your shell to stdout
  config        Edit the starship configuration
  explain       Explains the currently showing modules
  init          Prints the shell function used to execute starship
  module        Prints a specific prompt module
  preset        Prints a preset config
  print-config  Prints the computed starship configuration
  prompt        Prints the full starship prompt
  session       Generate random session key
  timings       Prints timings of all active modules
  toggle        Toggle a given starship module
  help          Print this message or the help of the given subcommand(s)

Options:
  -h, --help     Print help
  -V, --version  Print version
```
It's at least *significantly misleading* to say that enabling the module "adds Starship to your system" if it doesn't add the binary to PATH.

At most, the module could have an option `addToPath` (`boolean`), which should be **true by default.**
