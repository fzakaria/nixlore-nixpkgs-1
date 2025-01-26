From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waytrogen: 0.5.8 -> 0.6.3
Date: Sun, 26 Jan 2025 19:00:41 +0000
Message-ID: <376247.rc1929843924@nixpkgs.nixlore.dev>
In-Reply-To: <376247.patch.53a25ace5995@nixpkgs.nixlore.dev>
References: <376247@nixpkgs.nixlore.dev> <376247.patch.53a25ace5995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376247#discussion_r1929843924
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waytrogen/package.nix b/pkgs/by-name/wa/waytrogen/package.nix
> @@ -38,6 +40,9 @@ rustPlatform.buildRustPackage rec {
>    postInstall = ''
>      install -Dm644 waytrogen.desktop $out/share/applications/waytrogen.desktop
>      install -Dm644 README-Assets/WaytrogenLogo.svg $out/share/icons/hicolor/scalable/apps/waytrogen.svg
> +    while IFS= read -r lang; do
> +          mkdir -p $out/share/locale/$lang/LC_MESSAGES && msgfmt locales/$lang/LC_MESSAGES/waytrogen.po -o locales/$lang/LC_MESSAGES/waytrogen.mo && cp locales/$lang/LC_MESSAGES/waytrogen.mo $out/share/locale/$lang/LC_MESSAGES

This is a very long line.  Could you split it into multiple?  stdenv sets -e, so there's no need to combine commands with &&.
