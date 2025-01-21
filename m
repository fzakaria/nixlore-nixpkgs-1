From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: enable TPM support
Date: Tue, 21 Jan 2025 20:54:20 +0000
Message-ID: <375029.rc1924351061@nixpkgs.nixlore.dev>
In-Reply-To: <375029.rc1924293378@nixpkgs.nixlore.dev>
References: <375029@nixpkgs.nixlore.dev> <375029.rc1924293378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375029#discussion_r1924351061
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsecret/package.nix b/pkgs/by-name/li/libsecret/package.nix
> @@ -25,8 +25,15 @@
>    gjs,
>    libintl,
>    dbus,
> +  withTpm2Tss ? lib.meta.availableOn stdenv.hostPlatform tpm2-tss && stdenv.hostPlatform.isx86_64,
> +  abrmdSupport ? withTpm2Tss,

I disabled the TPM‐related options by default and added a `libsecret-tpm` package enabling `withTpm2Tss` so that Hydra runs the tests regularly.
