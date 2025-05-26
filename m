From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efibooteditor: init at 1.5.3
Date: Mon, 26 May 2025 07:37:00 +0000
Message-ID: <411030.rc2106741858@nixpkgs.nixlore.dev>
In-Reply-To: <411030.rc2106687777@nixpkgs.nixlore.dev>
References: <411030@nixpkgs.nixlore.dev> <411030.rc2106687777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411030#discussion_r2106741858
X-GitHub-Login: Aleksanaa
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

Because KDE has `qt.enable` which includes `qtbase` and `qtwayland`. Whether this should be used is controversial, as progagating Qt components from the system can cause other problems, such as incompatibility between Nixpkgs versions because Qt cannot load components from different version, and not working on non NixOS. Many wm users don't use `qt.enable` as well. Someone previously suggested to propagate `qtwayland` and `qtbase` like Qt5, but it has not done yet. So it's still needed at the moment
