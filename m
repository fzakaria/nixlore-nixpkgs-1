From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: enable TPM support
Date: Tue, 21 Jan 2025 20:39:54 +0000
Message-ID: <375029.rc1924336726@nixpkgs.nixlore.dev>
In-Reply-To: <375029.patch.3b14303c5955@nixpkgs.nixlore.dev>
References: <375029@nixpkgs.nixlore.dev> <375029.patch.3b14303c5955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375029#discussion_r1924336726
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsecret/package.nix b/pkgs/by-name/li/libsecret/package.nix
> @@ -99,25 +115,80 @@ stdenv.mkDerivation rec {
> [...]
> +            --tcti="swtpm:path=$swtpm/sock" \
> +            --allow-root \
> +            --flush-all \
> +            --session &
> +
> +          export TCTI="tabrmd:bus_type=session"
> +        ''
> +        + lib.optionalString (!abrmdSupport) ''

Why is this negated?
