From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Add meta.pkgConfigModules to gtk4 and dependencies
Date: Thu, 22 Feb 2024 02:18:45 +0000
Message-ID: <290448.rc1498533077@nixpkgs.nixlore.dev>
In-Reply-To: <290448.patch.bee5bd01061f@nixpkgs.nixlore.dev>
References: <290448@nixpkgs.nixlore.dev> <290448.patch.bee5bd01061f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290448#discussion_r1498533077
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -32,7 +33,7 @@ in
>    assert oldVer -> stdenv.isDarwin; # reduce likelihood of using old libxml2 unintentionally
>  
>  let
> -libxml = stdenv.mkDerivation rec {
> +libxml = stdenv.mkDerivation (finalAttrs: rec {

This `rec` I have kept because libxml package does something with `passthru` which I don't understand, and I don't want to break anything.
