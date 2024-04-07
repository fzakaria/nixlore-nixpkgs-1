From: "Eken-beep" <Eken-beep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmenu: fix null deref crash
Date: Sun, 07 Apr 2024 06:39:08 +0000
Message-ID: <297075.rc1554828173@nixpkgs.nixlore.dev>
In-Reply-To: <297075.patch.287f2c2fafdb@nixpkgs.nixlore.dev>
References: <297075@nixpkgs.nixlore.dev> <297075.patch.287f2c2fafdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297075#discussion_r1554828173
X-GitHub-Login: Eken-beep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wmenu/default.nix b/pkgs/applications/misc/wmenu/default.nix
> @@ -26,6 +26,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-9do7zL7yaZuqVjastySwjsByo5ja+KUP3590VjIyVnI=";
>    };
>  
> +  # Upstream patch needed to fix NULL deref
> +  patches = [
> +    (fetchpatch {
> +      url = "https://git.sr.ht/~adnano/wmenu/commit/2856dddcac861ddf248143e66ba164d7aa05a0bb.patch";
> +      hash = "sha256-P7SEjMssA8unNAlrgrTHm0uW5pefjpupPb4s/u2fTAM=";

works now
