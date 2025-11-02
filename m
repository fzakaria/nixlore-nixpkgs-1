From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/tests/incus: migrate test suite to runTestOn modules
Date: Sun, 02 Nov 2025 14:52:20 +0000
Message-ID: <401937.rc2484851970@nixpkgs.nixlore.dev>
In-Reply-To: <401937.patch.2c84737d3a45@nixpkgs.nixlore.dev>
References: <401937@nixpkgs.nixlore.dev> <401937.patch.2c84737d3a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401937#discussion_r2484851970
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/incus-tests.nix b/nixos/tests/incus/incus-tests.nix
> @@ -5,14 +5,26 @@
> [...]
>  let
>    cfg = config.tests.incus;
>  
> -  instanceScript = lib.foldlAttrs (
> -    acc: name: instance:
> -    acc + instance.testScript
> -  ) "" cfg.instances;
> +  vmsEnabled = lib.elem pkgs.stdenv.system [ "x86_64-linux" ];

Why?
