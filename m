From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] various: fix cross / strictDeps build
Date: Sun, 05 Jan 2025 23:54:33 +0000
Message-ID: <370256.rc1903375223@nixpkgs.nixlore.dev>
In-Reply-To: <370256.rc1903358543@nixpkgs.nixlore.dev>
References: <370256@nixpkgs.nixlore.dev> <370256.rc1903358543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256#discussion_r1903375223
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastjet-contrib/package.nix b/pkgs/by-name/fa/fastjet-contrib/package.nix
> @@ -14,13 +14,19 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-2apGVg/f2FCC8gKlqc5kdo/gxZhmDwEyBqjJwX7NDzY=";
>    };
>  
> +  nativeBuildInputs = [
> +    fastjet # fastjet-config
> +  ];

Right, okay, I see what you’re concerned about; `pkg-config` was just a comparison, not a suggestion.

But using the `hostPlatform` `fastjet-config` won’t work in cross scenarios, because the `buildPlatform` can’t necessarily execute it. So if the `fastjet-config` is tied to the `fastjet` it comes with then we have a more general problem. (Not handling cross properly is why these bespoke `*-config`s are usually evil…)
