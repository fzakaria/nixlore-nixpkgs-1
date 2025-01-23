From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: enable TPM support
Date: Thu, 23 Jan 2025 09:27:31 +0000
Message-ID: <375029.rc1926646408@nixpkgs.nixlore.dev>
In-Reply-To: <375029.rc1924336726@nixpkgs.nixlore.dev>
References: <375029@nixpkgs.nixlore.dev> <375029.rc1924336726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375029#discussion_r1926646408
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

Could you please clarify that in the comment? It looks confusing that the abrmd package is used when the corresponding argument is false.
