From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golly: fix build on darwin
Date: Thu, 22 May 2025 06:08:54 +0000
Message-ID: <409514.rc2101710047@nixpkgs.nixlore.dev>
In-Reply-To: <409514.patch.9be97d3de7ee@nixpkgs.nixlore.dev>
References: <409514@nixpkgs.nixlore.dev> <409514.patch.9be97d3de7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409514#discussion_r2101710047
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/golly/default.nix b/pkgs/applications/science/misc/golly/default.nix
> @@ -62,13 +77,18 @@ stdenv.mkDerivation rec {
> [...]
> -    platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [
> +      raskin
> +      siraben
> +    ];
> +    platforms = lib.platforms.unix;
>      downloadPage = "https://sourceforge.net/projects/golly/files/golly";

```suggestion
    homepage = "https://golly.sourceforge.io/";
    downloadPage = "https://sourceforge.net/projects/golly/files/golly";
```
If you add this I can close my PR :)
