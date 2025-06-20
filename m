From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Fri, 20 Jun 2025 12:32:25 +0000
Message-ID: <417048.rc2158855956@nixpkgs.nixlore.dev>
In-Reply-To: <417048.rc2154313524@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev> <417048.rc2154313524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2158855956
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/source/package.nix b/pkgs/by-name/jo/joplin-desktop/source/package.nix
> @@ -0,0 +1,217 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "joplin";
> +      desktopName = "Joplin";
> +      exec = "joplin-desktop --no-sandbox %U";

I took all of that from the current package's desktop file, which comes from the AppImage. It seems to be only relevant for the AppImage, see [here](https://github.com/laurent22/joplin/blob/0fec5779321109a0db6af98db9a1237fc28b4b6d/packages/lib/utils/processStartFlags.ts#L134). In the upstream .deb it's not there. I'll remove it.
