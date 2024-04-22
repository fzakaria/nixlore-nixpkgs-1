From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aphorme: init at 0.1.19
Date: Mon, 22 Apr 2024 04:43:21 +0000
Message-ID: <304603.rc1574117164@nixpkgs.nixlore.dev>
In-Reply-To: <304603.patch.b81e02613c57@nixpkgs.nixlore.dev>
References: <304603@nixpkgs.nixlore.dev> <304603.patch.b81e02613c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304603#discussion_r1574117164
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aphorme/package.nix b/pkgs/by-name/ap/aphorme/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  runtimeDependencies = [
> +    wayland
> +    libGL
> +    libxkbcommon
> +  ];
> +  autoPatchelfIgnoreMissingDeps = [ "libgcc_s.so.1" ];

```suggestion

  buildInputs = [ stdenv.cc.cc.lib ];
```
seems more reliable. `autoPatchelfIgnoreMissingDeps` is barely used in the nixpkgs codebase and should probably be reserved for exceptional situations.
