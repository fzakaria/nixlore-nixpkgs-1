From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkstyle: build from sources
Date: Tue, 17 Feb 2026 21:47:01 +0000
Message-ID: <395335.rc2819234337@nixpkgs.nixlore.dev>
In-Reply-To: <395335.patch.a1f6ee9d284c@nixpkgs.nixlore.dev>
References: <395335@nixpkgs.nixlore.dev> <395335.patch.a1f6ee9d284c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395335#discussion_r2819234337
X-GitHub-Login: marcin-serwin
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

Does it still contain bytecode? Could you put some explanation in a comment above this line?
