From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkstyle: build from sources
Date: Wed, 18 Feb 2026 17:00:51 +0000
Message-ID: <395335.rc2823425340@nixpkgs.nixlore.dev>
In-Reply-To: <395335.rc2819234337@nixpkgs.nixlore.dev>
References: <395335@nixpkgs.nixlore.dev> <395335.rc2819234337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395335#discussion_r2823425340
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

Yup, since it depends on other java libraries packages as JARs
