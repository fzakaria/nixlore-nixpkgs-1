From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rundeck: add update script
Date: Mon, 28 Apr 2025 14:50:17 +0000
Message-ID: <401735.rc2063834716@nixpkgs.nixlore.dev>
In-Reply-To: <401735.rc2063071316@nixpkgs.nixlore.dev>
References: <401735@nixpkgs.nixlore.dev> <401735.rc2063071316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401735#discussion_r2063834716
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rundeck/package.nix b/pkgs/by-name/ru/rundeck/package.nix
> @@ -43,6 +44,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    version=$(echo "$latest_tag" | sed -E 's/^v//')
> +    full_version="$version-$(date +"%Y%m%d")"
> +
> +    if [[ "x$UPDATE_NIX_OLD_VERSION" != "x$full_version" ]]; then
> +      download_url="https://packagecloud.io/pagerduty/rundeck/packages/java/org.rundeck/rundeck-$full_version.war/artifacts/rundeck-$full_version.war/download?distro_version_id=167"
> +      hash=$(curl -L "$download_url" | nix-hash --flat --type sha256 --base32 - | nix hash to-sri --type sha256)
> +      update-source-version "$UPDATE_NIX_ATTR_PATH" "$full_version" "$hash"
> +    fi

Im not sure that is needed for me this just skip to anything is the same.
```
Not updating version, already 5.11.1-20250415
No changes detected, skipping remaining steps
```
