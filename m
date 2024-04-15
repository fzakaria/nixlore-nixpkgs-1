From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: remove `python` from dependencies
Date: Mon, 15 Apr 2024 16:15:29 +0000
Message-ID: <304313.rc1566048108@nixpkgs.nixlore.dev>
In-Reply-To: <304313.rc1566021860@nixpkgs.nixlore.dev>
References: <304313@nixpkgs.nixlore.dev> <304313.rc1566021860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304313#discussion_r1566048108
X-GitHub-Login: drupol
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

I fixed it by adding it to the `buildInputs` in the `runCommand`. Is it OK for you?
