From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] JDK updates and removals
Date: Mon, 11 Nov 2024 20:48:51 +0000
Message-ID: <344544.rc1837178995@nixpkgs.nixlore.dev>
In-Reply-To: <344544.rc1835149121@nixpkgs.nixlore.dev>
References: <344544@nixpkgs.nixlore.dev> <344544.rc1835149121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344544#discussion_r1837178995
X-GitHub-Login: emilazy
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

Honestly if we wanted to diverge from the Fedora policy of LTSes + rolling latest release then I’d prefer simply skipping the 6‐month releases entirely. They go EOL like clockwork so software choosing to live on the bleeding edge should be prepared to roll over to the next release when it comes out – that’s the price of relying on features in releases with a very limited support lifespan. Why a first‐party project like `jextract` can’t keep up with that, I don’t know; you’d presumably have to ask the OpenJDK developers. It’s already a huge pain for Nixpkgs to deal with software with such a limited lifespan that isn’t perfectly synchronized to our release cycle.

Note that we usually carry only one version of software in Nixpkgs; OpenJDK is already very high up the list of packages we carry a large number of versions for, with e.g. more versions than Node.js and the same number as CPython 3. We mark EOL language implementations as insecure and consider them high priorities for removal because they are highly complex pieces of software with a huge attack surface that has a downstream security impact on every package that uses them. Just look at the [OpenJDK Vulnerability Advisories](https://openjdk.org/groups/vulnerability/advisories/) to see how regularly security issues are found and fixed. EOL JDKs don’t get those fixes.
