From: "yamashitax" <yamashitax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Sun, 29 Mar 2026 20:42:23 +0000
Message-ID: <333546.rc3006745704@nixpkgs.nixlore.dev>
In-Reply-To: <333546.patch.230998b48fcd@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev> <333546.patch.230998b48fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#discussion_r3006745704
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -1,29 +1,365 @@
> [...]
> +
> +    for imageset in Kit/Supporting\ Files/Assets.xcassets/*.imageset; do
> +      copyImageset "$imageset" "$(basename "$imageset" .imageset)" \
> +        "$app/Contents/Frameworks/Kit.framework/Resources"
> +    done
> +
> +    printf '%s' ${lib.escapeShellArg (mainInfoPlist finalAttrs.version)} > "$app/Contents/Info.plist"
> +

```suggestion

    # Splice CFBundleVersion from upstream's checked-in Info.plist so it stays
    # in sync automatically — nix-update-script bumps the tag & hash, and the
    # new source tree carries the correct build number.
    bundleVersion=$(sed -n '/<key>CFBundleVersion<\/key>/{n;s/.*<string>\(.*\)<\/string>.*/\1/p;}' \
      "Stats/Supporting Files/Info.plist")
    sed -i "s|</dict>|<key>CFBundleVersion</key><string>$bundleVersion</string></dict>|" \
      "$app/Contents/Info.plist"

```
Since the `CFBundleVersion` is readable at buildtime we should be able to extract it.
This way it should be caught by `nix-update-script`.
