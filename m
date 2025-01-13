From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsperf: add musl fix
Date: Mon, 13 Jan 2025 22:51:22 +0000
Message-ID: <370881.rc1913903852@nixpkgs.nixlore.dev>
In-Reply-To: <370881.rc1913893662@nixpkgs.nixlore.dev>
References: <370881@nixpkgs.nixlore.dev> <370881.rc1913893662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370881#discussion_r1913903852
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsperf/package.nix b/pkgs/by-name/dn/dnsperf/package.nix
> @@ -33,6 +34,16 @@ stdenv.mkDerivation rec {
>      openssl
>    ];
>  
> +  patches = lib.optional stdenv.hostPlatform.isMusl [

oh, that's interesting, i'm surprised it worked with the list of lists
