From: "Tenshou170" <Tenshou170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] waydroid-helper: fix dependencies and `WrapperArgs` issues
Date: Sat, 21 Jun 2025 05:53:59 +0000
Message-ID: <412027.rc2159881032@nixpkgs.nixlore.dev>
In-Reply-To: <412027.rc2145287639@nixpkgs.nixlore.dev>
References: <412027@nixpkgs.nixlore.dev> <412027.rc2145287639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412027#discussion_r2159881032
X-GitHub-Login: Tenshou170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
> @@ -54,6 +55,7 @@ python3Packages.buildPythonApplication rec {
>      pkg-config
>      wrapGAppsHook4
>      desktop-file-utils
> +    fakeroot

@emaryn like this?
`makeWrapperArgs = [ "\${gappsWrapperArgs[@]} --prefix PATH : ${lib.makeBinPath [ fakeroot ]}" ];`
