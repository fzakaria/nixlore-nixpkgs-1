From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nagios: handleTest -> runTest
Date: Wed, 09 Jul 2025 17:39:54 +0000
Message-ID: <423534.rc2195626998@nixpkgs.nixlore.dev>
In-Reply-To: <423534.patch.f253690f029e@nixpkgs.nixlore.dev>
References: <423534@nixpkgs.nixlore.dev> <423534.patch.f253690f029e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423534#discussion_r2195626998
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nagios.nix b/nixos/tests/nagios.nix
> @@ -1,124 +1,120 @@
> [...]
> -                }
> +  nodes.machine =
> +    { pkgs, ... }:
> +    let
> +      writer = hostPkgs.writeShellScript "write" ''
> +        set -x
> +        echo "$@"  >> /tmp/notifications
> +      '';

This shell-script needs to run on the guest, right? So `hostPkgs` seems wrong, because it would use the wrong interpreter when running the test in a cross-setting?
