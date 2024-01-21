From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sun, 21 Jan 2024 23:59:21 +0000
Message-ID: <270727.rc1461224237@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1408618264@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1408618264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1461224237
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -62,6 +62,21 @@ let
>      ]) etc'}
>    '';
>  
> +  etcHardlinks = filter (f: f.mode != "symlink") etc';
> +
> +  build-composefs-dump = pkgs.runCommand "build-composefs-dump.py"

Yes, but writePython3 runs flake8 in the `checkPhase`. Since I have been convinced that we should rather not do any checks (because they pull in unnecessary dependencies---a pain I'm feeling as well especially when re-building foundational software like systemd) this doesn't make sense to my anymore either.
