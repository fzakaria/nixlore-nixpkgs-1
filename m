From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccemux: mark broken (download fails hash validation)
Date: Thu, 18 Jan 2024 07:24:09 +0000
Message-ID: <272193.rc1457028843@nixpkgs.nixlore.dev>
In-Reply-To: <272193.rc1415150587@nixpkgs.nixlore.dev>
References: <272193@nixpkgs.nixlore.dev> <272193.rc1415150587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272193#discussion_r1457028843
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ccemux/default.nix b/pkgs/applications/emulators/ccemux/default.nix
> @@ -64,5 +64,6 @@ stdenv.mkDerivation rec {
>      sourceProvenance = with sourceTypes; [ binaryBytecode ];
>      license = licenses.mit;
>      maintainers = with maintainers; [ CrazedProgrammer viluon ];
> +    broken = true; # download of CCEmuX-cct.jar fails hash validation

Since I don't use this software I am not qualified to decide if that's safe.

Usually the best course here is to mark the package as `broken` and if nobody steps up, let the package get garbage-collected.  If somebody does step up to audit the mysteriously-changed binary jarfile, and wants to take the reputational risk upon themselves, more power to them!
