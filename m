From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: 25.6.2 -> 25.6.4
Date: Mon, 23 Jun 2025 09:04:55 +0000
Message-ID: <419083.rc2161098380@nixpkgs.nixlore.dev>
In-Reply-To: <419083.rc2161071766@nixpkgs.nixlore.dev>
References: <419083@nixpkgs.nixlore.dev> <419083.rc2161071766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419083#discussion_r2161098380
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qo/qownnotes/package.nix b/pkgs/by-name/qo/qownnotes/package.nix
> @@ -41,11 +42,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      botan3
> +    libgit2
>    ] ++ lib.optionals stdenv.hostPlatform.isLinux [ qt6Packages.qtwayland ];
>  
>    cmakeFlags = [
>      "-DQON_QT6_BUILD=ON"
>      "-DBUILD_WITH_SYSTEM_BOTAN=ON"
> +    "-DBUILD_WITH_LIBGIT2=ON"

Nah, it's working fine. I just called it "experimental", because I didn't want to bake this into every build system I maintain (so that not all people are expecting that to work for them now), and I also want to add more stuff for it in the future.
