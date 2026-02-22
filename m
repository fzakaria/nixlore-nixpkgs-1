From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkstyle: build from sources
Date: Sun, 22 Feb 2026 01:30:45 +0000
Message-ID: <395335.rc2836938152@nixpkgs.nixlore.dev>
In-Reply-To: <395335.rc2819234337@nixpkgs.nixlore.dev>
References: <395335@nixpkgs.nixlore.dev> <395335.rc2819234337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395335#discussion_r2836938152
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkstyle/package.nix b/pkgs/by-name/ch/checkstyle/package.nix
> @@ -38,9 +48,15 @@ stdenvNoCC.mkDerivation rec {
>      '';
>      homepage = "https://checkstyle.org/";
>      changelog = "https://checkstyle.org/releasenotes.html#Release_${version}";
> -    sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +    sourceProvenance = with sourceTypes; [
> +      fromSource
> +      binaryBytecode

I would prefer not to since it is a common knowledge and case for any Java package and explicitly duplicating this as a comment would just bloat it and make inconsistent with other Java packages.
