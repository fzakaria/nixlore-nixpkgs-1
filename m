From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dash-mpd-cli:_0.2.23_=E2=86=92_0.2.24?=
Date: Sat, 18 Jan 2025 22:16:52 +0000
Message-ID: <367525.rc1921246038@nixpkgs.nixlore.dev>
In-Reply-To: <367525.rc1921189042@nixpkgs.nixlore.dev>
References: <367525@nixpkgs.nixlore.dev> <367525.rc1921189042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367525#discussion_r1921246038
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dash-mpd-cli/package.nix b/pkgs/by-name/da/dash-mpd-cli/package.nix
> @@ -1,33 +1,63 @@
> [...]
> +  shaka-packager-wrapped = stdenvNoCC.mkDerivation {
> +    name = "shaka-packager-wrapped";
> +    phases = [ "installPhase" ];
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      ln -s ${lib.getExe shaka-packager} $out/bin/shaka-packager
> +    '';
> +  };

I can't find any other distros that package shaka-packager. [The AUR package](https://aur.archlinux.org/packages/shaka-packager-bin) uses [the upstream binary name](https://github.com/shaka-project/shaka-packager/releases) ([which is just `packager`](https://shaka-project.github.io/shaka-packager/html/documentation.html#getting-shaka-packager)).
