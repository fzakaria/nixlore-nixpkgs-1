From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Sun, 17 Nov 2024 02:48:42 +0000
Message-ID: <265771.rc1845277362@nixpkgs.nixlore.dev>
In-Reply-To: <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1845277362
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,186 @@
> [...]
> +  };
>  
> -  runtimeDependencies = [
> -    glib-networking
> -    libappindicator
> -    libayatana-appindicator
> -  ];
> +  frontend = stdenv.mkDerivation {

I wouldn't recommend splitting this derivation. In most cases, it's much easier to pull pnpmDeps, pnpm.configHook, etc., into the main derivation and let cargo-tauri build as intended. You can see an example of this in the [test app](https://github.com/NixOS/nixpkgs/blob/cd43d6867192ddfb98ba106065a89790e2722b3f/pkgs/by-name/ca/cargo-tauri/test-app.nix)
