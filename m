From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gauge: add plugin support
Date: Thu, 18 Apr 2024 19:12:39 +0000
Message-ID: <295283.rc1571246418@nixpkgs.nixlore.dev>
In-Reply-To: <295283.patch.53d13d417fc2@nixpkgs.nixlore.dev>
References: <295283@nixpkgs.nixlore.dev> <295283.patch.53d13d417fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295283#discussion_r1571246418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gauge/plugins/make-gauge-plugin.nix b/pkgs/development/tools/gauge/plugins/make-gauge-plugin.nix
> @@ -0,0 +1,94 @@
> [...]
> +        system=$1
> +        url=$2
> +
> +        echo "Fetching hash for $system"
> +        hash=$(nix-prefetch-url --type sha256 $url --unpack)
> +        sriHash="$(nix hash to-sri --type sha256 $hash)"
> +
> +        yq -iPoj ". + { \"$system\": { \"url\": \"$url\", \"hash\": \"$sriHash\" } }" "$tempfile"

```suggestion
        yq -iPoj '. + { "$system": { "url": "$url", "hash": "$sriHash" } }' "$tempfile"
```
I think we can avoid the escaping hell here
