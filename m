From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.buildFHSEnv.libtinfo: init
Date: Sat, 13 Jan 2024 18:42:19 +0000
Message-ID: <279844.rc1451587349@nixpkgs.nixlore.dev>
In-Reply-To: <279844.rc1446462486@nixpkgs.nixlore.dev>
References: <279844@nixpkgs.nixlore.dev> <279844.rc1446462486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279844#discussion_r1451587349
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

Ah, indeed `mainProgram` is only the exe name; I got confused.

Though thinking about it again, with  `mainProgram` we could use `getExe` here. That's a discussion for another PR though.
