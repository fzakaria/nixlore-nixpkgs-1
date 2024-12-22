From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.46.1 -> 0.46.2; hyprland-qtutils: init at 0.1.1
Date: Sun, 22 Dec 2024 23:43:29 +0000
Message-ID: <367113.rc1895099147@nixpkgs.nixlore.dev>
In-Reply-To: <367113.patch.b74a56e2acce@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev> <367113.patch.b74a56e2acce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113#discussion_r1895099147
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-qtutils/package.nix b/pkgs/by-name/hy/hyprland-qtutils/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  hyprgraphics,
> +}:
> +let
> +  version = "0.1.1";
> +  inherit (lib.sources) cleanSource cleanSourceWith;
> +  inherit (lib.strings) hasSuffix makeBinPath;
> +in
> +stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

With this we can reference `finalAttrs.version` inside `fetchFromGitHub`.
