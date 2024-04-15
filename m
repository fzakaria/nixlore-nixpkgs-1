From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: remove `python` from dependencies
Date: Mon, 15 Apr 2024 15:56:49 +0000
Message-ID: <304313.rc1566021860@nixpkgs.nixlore.dev>
In-Reply-To: <304313.patch.9d5b57fde3e1@nixpkgs.nixlore.dev>
References: <304313@nixpkgs.nixlore.dev> <304313.patch.9d5b57fde3e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304313#discussion_r1566021860
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -306,40 +291,6 @@ let
> [...]
> -      shellPath = "/bin/fish";
> -      tests = {
> -        nixos = lib.optionalAttrs stdenv.isLinux nixosTests.fish;
> -
> -        # Test the fish_config tool by checking the generated splash page.
> -        # Since the webserver requires a port to run, it is not started.
> -        fishConfig =
> -          let fishScript = writeText "test.fish" ''

We could fix the test by adding python to `PATH`.
