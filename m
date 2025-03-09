From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kazumi: 1.5.4 -> 1.5.6
Date: Sun, 09 Mar 2025 14:09:05 +0000
Message-ID: <380274.rc1986332915@nixpkgs.nixlore.dev>
In-Reply-To: <380274.patch.c5a489962fb4@nixpkgs.nixlore.dev>
References: <380274@nixpkgs.nixlore.dev> <380274.patch.c5a489962fb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380274#discussion_r1986332915
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
> @@ -89,25 +93,44 @@ flutter327.buildFlutterApplication rec {
> [...]
> +      media_kit_libs_android_video = media_kit-hash;
> +      media_kit_libs_ios_video = media_kit-hash;
> +      media_kit_libs_linux = media_kit-hash;
> +      media_kit_libs_macos_video = media_kit-hash;
> +      media_kit_libs_video = media_kit-hash;
> +      media_kit_libs_windows_video = media_kit-hash;
> +      media_kit_video = media_kit-hash;
> +    };

Could you please elaborate how those `gitHashes` are related to the update?

My observations:
- I can either revert the changes to those hashes or keep them - it builds fine in both cases.
- The update script does not update the hashes.

This is error-prone. Every PR created by r-ryantm will appear fine, even when the hashes were not updated.

Could the update-script handle those hashes, too?
