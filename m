From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hotspot: 1.4.1 -> 1.5.0
Date: Fri, 26 Apr 2024 12:15:14 +0000
Message-ID: <306956.rc1580944043@nixpkgs.nixlore.dev>
In-Reply-To: <306956.rc1580939508@nixpkgs.nixlore.dev>
References: <306956@nixpkgs.nixlore.dev> <306956.rc1580939508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306956#discussion_r1580944043
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
> @@ -64,6 +70,7 @@ mkDerivation rec {
>  
>    qtWrapperArgs = [
>      "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ rustc-demangle ]}"

It does dlopen rustc_demangle. We could probably replace it with a patchelf call.
