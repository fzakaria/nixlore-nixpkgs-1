From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: gate `elfutils` on `lib.meta.availableOn stdenv.hostPlatform elfutils`
Date: Wed, 27 Mar 2024 14:46:32 +0000
Message-ID: <299250.rc1541268525@nixpkgs.nixlore.dev>
In-Reply-To: <299250.patch.0ca2dd1fd520@nixpkgs.nixlore.dev>
References: <299250@nixpkgs.nixlore.dev> <299250.patch.0ca2dd1fd520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299250#discussion_r1541268525
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
> @@ -67,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ] ++ lib.optionals stdenv.isLinux [
>      libcap
>      libunwind
> +  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [

Does not cause a rebuild
