From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bold: init at 0.1.0
Date: Fri, 07 Feb 2025 10:14:34 +0000
Message-ID: <373289.rc1946293093@nixpkgs.nixlore.dev>
In-Reply-To: <373289.rc1946283990@nixpkgs.nixlore.dev>
References: <373289@nixpkgs.nixlore.dev> <373289.rc1946283990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373289#discussion_r1946293093
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bold/package.nix b/pkgs/by-name/bo/bold/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [
> +    zig_0_13.hook
> +  ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "-v" ];
> +

`gitUpdater` is a simpler one (cannot handle packages with `cargoHash` & co).
As its code lives in `nixpkgs`, it is somehow preferred (not a big deal though).

Anyway, it could be nice having an update script in this derivation.
