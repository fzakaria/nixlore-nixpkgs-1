From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] lomiri: OTA-4 update
Date: Thu, 01 Feb 2024 12:43:54 +0000
Message-ID: <284515.rc1474404649@nixpkgs.nixlore.dev>
In-Reply-To: <284515.patch.35e3a82a7209@nixpkgs.nixlore.dev>
References: <284515@nixpkgs.nixlore.dev> <284515.patch.35e3a82a7209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284515#discussion_r1474404649
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix b/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
> @@ -116,10 +93,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" (lib.concatStringsSep ";" [
> +      # Exclude tests
> +      "-E" (lib.strings.escapeShellArg "(${lib.concatStringsSep "|" [
> +        # https://gitlab.com/ubports/development/core/lomiri-download-manager/-/merge_requests/24#note_1746801673
> +        "^client_test_group_manager_watch"
> +      ]})")
> +    ]))
> +*/

Is this intended to remain present but commented out?
