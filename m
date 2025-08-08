From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] telegram-mac-bin: init at 13.4.0.283679
Date: Fri, 08 Aug 2025 06:40:21 +0000
Message-ID: <403243.rc2262071468@nixpkgs.nixlore.dev>
In-Reply-To: <403243.patch.0dac36987704@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev> <403243.patch.0dac36987704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243#discussion_r2262071468
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telegram-mac-bin/package.nix b/pkgs/by-name/te/telegram-mac-bin/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    short_version=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@*[local-name()='shortVersionString'])" -)
> +    url=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@url)" -)
> +
> +    new_version="$short_version.$version"
> +    sha256=$(nix-prefetch-url --unpack --name source $url)
> +    new_sha=$(nix hash convert --to base64 sha256:$sha256)
> +
> +    update-source-version ${pname} $new_version $new_sha

```suggestion
    update-source-version ${finalAttrs.pname} $new_version $new_sha
```
