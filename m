From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: enable TLS verification when `NIX_SSL_CERT_FILE` is set
Date: Mon, 21 Oct 2024 16:54:42 +0000
Message-ID: <350222.rc1809168042@nixpkgs.nixlore.dev>
In-Reply-To: <350222.patch.f829274128e2@nixpkgs.nixlore.dev>
References: <350222@nixpkgs.nixlore.dev> <350222.patch.f829274128e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350222#discussion_r1809168042
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -19,7 +19,7 @@ curl=(
>      --user-agent "curl/$curlVersion Nixpkgs/$nixpkgsVersion"
>  )
>  
> -if ! [ -f "$SSL_CERT_FILE" ]; then
> +if [ "$SSL_CERT_FILE" == "/no-cert-file.crt" ]; then

Maybe include a comment providing a link over to `pkgs/stdenv/generic/setup.sh` which sets this.
