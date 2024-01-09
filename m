From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.buildFHSEnv.libtinfo: init
Date: Tue, 09 Jan 2024 18:34:34 +0000
Message-ID: <279844.rc1446462486@nixpkgs.nixlore.dev>
In-Reply-To: <279844.patch.3b6e224d123b@nixpkgs.nixlore.dev>
References: <279844@nixpkgs.nixlore.dev> <279844.patch.3b6e224d123b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279844#discussion_r1446462486
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/buildFHSEnv/default.nix b/pkgs/test/buildFHSEnv/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +let
> +  makeSharedObjectTest = sharedObject: targetPkgs: let
> +    lddFHSEnv = buildFHSEnv {
> +      name = "ldd-with-ncurses-FHS-env";
> +      inherit targetPkgs;
> +      runScript = "ldd";
> +    };
> +    ldd-in-FHS = "${lddFHSEnv}/bin/${lddFHSEnv.name}";

This is fine but we should probably just provide buildFHSEnv outputs a meta.mainProgram that internalises this logic.
