From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatgpt: 1.2025.014 -> 1.2025.057
Date: Thu, 06 Mar 2025 00:59:33 +0000
Message-ID: <387273.rc1982400345@nixpkgs.nixlore.dev>
In-Reply-To: <387273.patch.72482476c105@nixpkgs.nixlore.dev>
References: <387273@nixpkgs.nixlore.dev> <387273.patch.72482476c105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387273#discussion_r1982400345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatgpt/update.sh b/pkgs/by-name/ch/chatgpt/update.sh
> @@ -10,10 +10,13 @@ DOWNLOAD_URL=$(echo "$XML_DATA" | xmllint --xpath 'string(//item[1]/enclosure/@u
> 
>  HASH=$(nix-prefetch-url $DOWNLOAD_URL | xargs nix hash convert --hash-algo sha256)
> 
> -cat > source.nix << _EOF_
> +NIXPKGS_CHATGPT_PATH="$(cd $(dirname ${BASH_SOURCE[0]}) && pwd)"

```suggestion
NIXPKGS_CHATGPT_PATH="$(dirname ${BASH_SOURCE[0]})"
```
We don't need cd and pwd
