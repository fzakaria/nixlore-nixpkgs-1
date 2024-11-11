From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] JDK updates and removals
Date: Mon, 11 Nov 2024 20:44:36 +0000
Message-ID: <344544.rc1837173670@nixpkgs.nixlore.dev>
In-Reply-To: <344544.rc1835149121@nixpkgs.nixlore.dev>
References: <344544@nixpkgs.nixlore.dev> <344544.rc1835149121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344544#discussion_r1837173670
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jextract/package.nix b/pkgs/by-name/je/jextract/package.nix
> @@ -46,8 +46,10 @@ stdenv.mkDerivation {
> [...]
>      mainProgram = "jextract";
>      homepage = "https://github.com/openjdk/jextract";
> -    platforms = jdk22.meta.platforms;
> +    platforms = jdk23.meta.platforms;
>      license = licenses.gpl2Only;
>      maintainers = with maintainers; [ jlesquembre sharzy ];
> +    # Not yet updated for JDK 23
> +    broken = true;

> The `jextract` for the LTS JDK 21 is still in‐tree.

As I mentioned in my reply above, this version is not very useful because it is for a non-final FFM API and requires use of JDK 21 with "preview features" enabled.

> There’s been seemingly no movement in the `jextract` repository porting it to a non‐EOL JDK

This appears to be the case and is disappointing. Maybe someone should reach out to the OpenJDK project and ask about it.

> we can’t let the list of insecure, unsupported JDKs keep growing indefinitely

I agree. But hopefully there's a way to do this with a little more warning (e.g. a 3-6 months) to dependent projects.
