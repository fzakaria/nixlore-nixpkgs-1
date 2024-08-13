From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: 24.8.3 -> 24.8.5
Date: Tue, 13 Aug 2024 20:05:35 +0000
Message-ID: <334463.rc1715860486@nixpkgs.nixlore.dev>
In-Reply-To: <334463.patch.4e96e0455c79@nixpkgs.nixlore.dev>
References: <334463@nixpkgs.nixlore.dev> <334463.patch.4e96e0455c79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334463#discussion_r1715860486
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -47,8 +47,11 @@ stdenv.mkDerivation {
> [...]
>    ] ++ lib.optionals stdenv.isLinux [ qtwayland ];
>  
> -  qmakeFlags = [
> -    "USE_SYSTEM_BOTAN=1"
> +  cmakeFlags = [
> +    "-DQON_QT6_BUILD=ON"
> +    "-DUSE_SYSTEM_BOTAN=1"
> +    "-DBUILD_WITH_SYSTEM_BOTAN=ON"

Why do we have two options with the same functionality?
