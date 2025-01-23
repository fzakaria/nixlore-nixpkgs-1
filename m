From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: enable TPM support
Date: Thu, 23 Jan 2025 09:28:08 +0000
Message-ID: <375029.rc1926647376@nixpkgs.nixlore.dev>
In-Reply-To: <375029@nixpkgs.nixlore.dev>
References: <375029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375029#discussion_r1926647376
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9766,6 +9766,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) ApplicationServices Foundation;
>    };
>  
> +  libsecret-tpm = libsecret.override { withTpm2Tss = true; };

This should be listed in `passthru.tests` so that it does not get lost.
