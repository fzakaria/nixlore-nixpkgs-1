From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Sun, 20 Apr 2025 01:57:30 +0000
Message-ID: <397604.rc2051615590@nixpkgs.nixlore.dev>
In-Reply-To: <397604.patch.e21c23dd0b27@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev> <397604.patch.e21c23dd0b27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#discussion_r2051615590
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
> @@ -202,6 +202,12 @@ makeCWrapper() {
>      printf '\n%s\n' "}"
>  }
>  
> +# argStrToArray VARNAME ARGSTR
> +argStrToArray() {
> +    eval "$1=()"
> +    eval "$(printf "%s" "${2//$'\n'/\\n}" | xargs -n 1 printf "$1+=(%q);")"

Can I xargs?
