From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Fix cross for most versions
Date: Thu, 07 Nov 2024 06:32:54 +0000
Message-ID: <353952.rc1832129304@nixpkgs.nixlore.dev>
In-Reply-To: <353952.patch.fc465864227e@nixpkgs.nixlore.dev>
References: <353952@nixpkgs.nixlore.dev> <353952.patch.fc465864227e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353952#discussion_r1832129304
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -59,9 +60,9 @@
> [...]
>    openjfx_jdk ?
>      {
> -      "17" = openjfx17;
> -      "21" = openjfx21;
> -      "23" = openjfx23;
> +      "17" = openjfx17.__spliced.buildBuild or openjfx17;
> +      "21" = openjfx21.__spliced.buildBuild or openjfx21;
> +      "23" = openjfx23.__spliced.buildBuild or openjfx23;

I’m not sure this is right – OpenJFX is just here to get its path embedded into the resulting JDK and the native binary parts of it are run on the host.

(Actually, embedding OpenJFX is sorta‐kinda‐deprecated and I’d like to get rid of it for 25.05 in favour of treating it like a normal dependency, but that’s another matter.)
