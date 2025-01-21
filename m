From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: enable TPM support
Date: Tue, 21 Jan 2025 19:57:31 +0000
Message-ID: <375029.rc1924293378@nixpkgs.nixlore.dev>
In-Reply-To: <375029.patch.3b14303c5955@nixpkgs.nixlore.dev>
References: <375029@nixpkgs.nixlore.dev> <375029.patch.3b14303c5955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375029#discussion_r1924293378
X-GitHub-Login: vikanezrimaya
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

While the described use-case is certainly interesting from a security standpoint, I don't believe it's worth shipping to general users and cause a mass-rebuild of everything depending on libsecret. **Proposal**: turn the tpm2-tss availability check into an assert and set both of these options to `false` by default.
