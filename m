From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigi: 3.6.1 -> 3.6.3
Date: Thu, 08 Feb 2024 23:29:08 +0000
Message-ID: <287165.rc1483703559@nixpkgs.nixlore.dev>
In-Reply-To: <287165.rc1482702269@nixpkgs.nixlore.dev>
References: <287165@nixpkgs.nixlore.dev> <287165.rc1482702269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287165#discussion_r1483703559
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sigi/default.nix b/pkgs/applications/misc/sigi/default.nix
> @@ -2,14 +2,14 @@
> [...]
>    src = fetchCrate {
>      inherit pname version;
> -    sha256 = "sha256-UL4V/5XvqaqO4R2ievw379D/rzHf/ITgvG3BcSbMeTQ=";
> +    sha256 = "sha256-JGQ9UbkS3Q1ohy6vtiUlPijuffH4Gb99cZCKreGqE/U=";
>    };
>  
> -  cargoSha256 = "sha256-wzTUK4AvJmBK7LX7CLCAeAXLDxMJA/3qs/KT1+pMaoI=";
> +  cargoSha256 = "sha256-W/ekk4tsYxG7FXzJW5i0Ii7nLgDHCSCjO3couN+/sMk=";

old attributes only supported single  of hash algorith eg sha256, which means when when calling overrideAttrs, you had to know what type of hash each derivation used

with  `hash` attribute, you can use SRI hash notation ( which you already using ) and then you can use different type of hash algorithm with same `hash` attribute
