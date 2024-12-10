From: "olmokramer" <olmokramer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos-rebuild-ng: add module changes and port tests from nixos-rebuild
Date: Tue, 10 Dec 2024 18:53:11 +0000
Message-ID: <363922.c2532616054@nixpkgs.nixlore.dev>
In-Reply-To: <363922@nixpkgs.nixlore.dev>
References: <363922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363922#issuecomment-2532616054
X-GitHub-Login: olmokramer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yet more woes with the `repl` command :sweat_smile:: I have a wrapper script around `nixos-rebuild` that I call as follows:
```
rebuild <host1> <host2> <nixos-rebuild args>
```
It reads the command line arguments until it finds a hostname it doesn't know, and runs the following for each host it found:
```
nixos-rebuild <nixos-rebuild args> --flake '.#<hostN>' --target-host '<hostN>'
```
But when I run `rebuild <host1> repl` I'm getting this error:
```
nixos-rebuild: error: --target-host/--build-host is not supported with 'repl'
```
Is there any specific reason for this error, instead of ignoring the `--target-host` flag like the bash implementation did? I'd rather not have to figure out the actual subcommand that I'm running to know whether I should or should not append the `--target-host` flag.
