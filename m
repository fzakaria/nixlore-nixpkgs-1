From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlassian-plugin-sdk: init at 9.1.1
Date: Wed, 02 Oct 2024 13:30:17 +0000
Message-ID: <345085.rc1784534739@nixpkgs.nixlore.dev>
In-Reply-To: <345085.patch.1c3477b1dce0@nixpkgs.nixlore.dev>
References: <345085@nixpkgs.nixlore.dev> <345085.patch.1c3477b1dce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345085#discussion_r1784534739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlassian-plugin-sdk/package.nix b/pkgs/by-name/at/atlassian-plugin-sdk/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +          echo "The new version same as the old version."
> +          exit 0
> +      fi
> +
> +      DOWNLOAD_URL="${mavenGroupIdUrl}/${pname}/${version}/${pname}-$NEW_VERSION.tar.gz"
> +      NIX_HASH=$(nix hash to-sri sha256:$(nix-prefetch-url $DOWNLOAD_URL))
> +
> +      update-source-version "${pname}" "$NEW_VERSION" "$NIX_HASH" "$DOWNLOAD_URL"

```suggestion
      DOWNLOAD_URL="${mavenGroupIdUrl}/atlassian-plugin-sdk/${version}/atlassian-plugin-sdk-$NEW_VERSION.tar.gz"
      NIX_HASH=$(nix hash to-sri sha256:$(nix-prefetch-url $DOWNLOAD_URL))

      update-source-version "atlassian-plugin-sdk" "$NEW_VERSION" "$NIX_HASH" "$DOWNLOAD_URL"
```
