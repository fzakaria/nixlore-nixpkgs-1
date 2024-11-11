From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] JDK updates and removals
Date: Mon, 11 Nov 2024 20:39:52 +0000
Message-ID: <344544.rc1837167932@nixpkgs.nixlore.dev>
In-Reply-To: <344544.rc1835149121@nixpkgs.nixlore.dev>
References: <344544@nixpkgs.nixlore.dev> <344544.rc1835149121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344544#discussion_r1837167932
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

> older versions of Java that are possibly insecure

Well all software is possibly insecure. I know that you mean unmaintained, which is similar.

> We could just have marked the JDK22 (and all packages that depend on it) as insecure instead and keep it for longer

That would seem like a better solution to me.

> reduce the number of Java packages in the tree to make sure that the ones that we have are up to date

I agree with this as well. But I would suggest something like what I see for [java in Debian Trixie](https://packages.debian.org/trixie/java/) where they support:

* 17
* 21
* 22
* 23
* 24-ea

At an absolute minimum provide: LTS versions, the latest release, the previous release. It would also be nice to see EA versions installable through Nix, but obviously someone has to do the work.

Releases that are unmaintained upstream could be marked as unsupported/insecure/deprecated, just so long as projects aren't broken without a few months warning.

In the case of `jextract`, which is a tool to build bindings for Java's Foreign Function & Memory API which went final in JDK 22. The only way (I'm pretty sure) to build bindings for the final API is with the JDK 22-based jextract. So, at this point, there is no way to do that using nixpkgs.
