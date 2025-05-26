From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efibooteditor: init at 1.5.3
Date: Mon, 26 May 2025 07:11:12 +0000
Message-ID: <411030.rc2106702513@nixpkgs.nixlore.dev>
In-Reply-To: <411030.rc2106687777@nixpkgs.nixlore.dev>
References: <411030@nixpkgs.nixlore.dev> <411030.rc2106687777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411030#discussion_r2106702513
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ef/efibooteditor/package.nix b/pkgs/by-name/ef/efibooteditor/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isLinux efivar;
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    qt6.qttools
> +    qt6.wrapQtAppsHook

xfce and no qt.enable

```
nix repl .
Nix 2.28.3
Loading installable 'git+file:///shed/Projects/system#'...
Added 10 variables.
nix-repl> nixosConfigurations.iron.config.qt
{
  enable = false;
  platformTheme = null;
  style = null;
}
```
