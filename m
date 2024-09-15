From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-sounds-manager: init at 1.1.0.587
Date: Sun, 15 Sep 2024 22:25:49 +0000
Message-ID: <341856.rc1760363945@nixpkgs.nixlore.dev>
In-Reply-To: <341856.rc1760071153@nixpkgs.nixlore.dev>
References: <341856@nixpkgs.nixlore.dev> <341856.rc1760071153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341856#discussion_r1760363945
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  libXi,
> +  libXrandr,
> +  libICE,
> +  libSM,
> +  openssl,
> +}:
> +
> +stdenv.mkDerivation rec {

I have studied interpreters and compilers, and I am sure that changing a simple lexical lookup to a lookup through many levels of indirection that happen to the lexical set of attributes before they become `finalAttrs` can not speed anything up. I do not expect that it would noticeably slow evaluation of any attributes of this derivation down either, since attribute lookup should not be a significant factor anyway.

However, even if this had an impact on performance, it is still a stylistic choice and should be a matter of policy or consensus, not a matter of performance.
