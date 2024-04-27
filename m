From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hotspot: 1.4.1 -> 1.5.0
Date: Sat, 27 Apr 2024 08:04:24 +0000
Message-ID: <306956.rc1581755211@nixpkgs.nixlore.dev>
In-Reply-To: <306956.patch.02e3075e43f9@nixpkgs.nixlore.dev>
References: <306956@nixpkgs.nixlore.dev> <306956.patch.02e3075e43f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306956#discussion_r1581755211
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
> @@ -64,6 +70,7 @@ mkDerivation rec {
>  
>    qtWrapperArgs = [
>      "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ rustc-demangle ]}"
> +    "--prefix PATH : ${lib.makeBinPath [ linuxPackages.perf ]}"

While we are at adding stuff to `PATH`, maybe we should add binutils too so that the disassembly view works?
