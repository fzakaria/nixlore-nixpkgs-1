From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prevent some rebuilds for future Nix reformats
Date: Wed, 17 Jul 2024 02:42:28 +0000
Message-ID: <326430.rc1680330658@nixpkgs.nixlore.dev>
In-Reply-To: <326430.rc1679891836@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev> <326430.rc1679891836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430#discussion_r1680330658
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/info/relaxedsandbox.nix b/pkgs/tools/nix/info/relaxedsandbox.nix
> @@ -1,12 +1,9 @@
> [...]
> -    set -x
> -    # no cache: ${toString builtins.currentTime}
> -    test -d "$(dirname "$out")/../var/nix"
> -    touch $out
> -  ''
> +  pkgs = import <nixpkgs> { };
> +in
> +pkgs.runCommand "diagnostics-sandbox" { __noChroot = true; } ''

I'm not sure if we'll go for that in the end, but with https://github.com/NixOS/nixfmt/pull/222 (which also fixes your other complaint), this file would look like this instead:
```nix
let
  pkgs = import <nixpkgs> { };
in
pkgs.runCommand "diagnostics-sandbox"
  {
    __noChroot = true;
  }
  ''
    set -x
    # no cache: ${toString builtins.currentTime}
    test -d "$(dirname "$out")/../var/nix"
    touch $out
  ''
```
