From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiseunpacker: init at 1.3.3
Date: Sat, 24 Aug 2024 16:03:58 +0000
Message-ID: <336611.rc1730028265@nixpkgs.nixlore.dev>
In-Reply-To: <336611.r2258772594@nixpkgs.nixlore.dev>
References: <336611@nixpkgs.nixlore.dev> <336611.r2258772594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336611#discussion_r1730028265
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -41,6 +41,22 @@ lib.makeOverridable(
>            unpackPhase = ''
>              unzip -nq $src
>              chmod -R +rw .
> +
> +            function unescapeNupkgPaths () {

Can we leave this for a separate PR?  It shouldn't be needed for `wiseunpacker` anymore, and it will require a lot of packages to be tested.
