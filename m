From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: add lib to repl to make debugging even easier
Date: Thu, 18 Jan 2024 16:49:53 +0000
Message-ID: <279170.rc1457726493@nixpkgs.nixlore.dev>
In-Reply-To: <279170.patch.d059ce52ceb5@nixpkgs.nixlore.dev>
References: <279170@nixpkgs.nixlore.dev> <279170.patch.d059ce52ceb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279170#discussion_r1457726493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/test/repl.nix b/pkgs/os-specific/linux/nixos-rebuild/test/repl.nix
> @@ -0,0 +1,144 @@
> [...]
> +    send "config.networking.hostName\n"
> +    expect_simple "itsme"
> +
> +    expect_simple "nix-repl>"
> +    send "lib.version\n"
> +    expect_simple ${escapeExpect (
> +      # The version string is a bit different in the flake lib, so we expect a prefix and ignore the rest
> +      lib.strings.substring 0 4 (lib.strings.escapeNixString lib.version))}

Is it safe to use lib.version here? I am not sure if that would trigger a rebuild of this test on every commit.
