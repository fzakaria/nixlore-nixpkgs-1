From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] JDK updates and removals
Date: Mon, 11 Nov 2024 21:20:48 +0000
Message-ID: <344544.rc1837218080@nixpkgs.nixlore.dev>
In-Reply-To: <344544.rc1835149121@nixpkgs.nixlore.dev>
References: <344544@nixpkgs.nixlore.dev> <344544.rc1835149121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344544#discussion_r1837218080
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

[This mailing list message](https://mail.openjdk.org/pipermail/jextract-dev/2024-September/001948.html) claims that `jextract` should basically “just work” with JDK 23. That was unfortunately not my experience, but it could just be build system issues I’d be running into, so if someone wanted to have a go at getting the package unbroken I suspect it shouldn’t be too difficult.

Edit: It looks like they just released an early access build a few days ago that they claim has Java 23 compatibility. Perhaps a version bump is all it would take now.
