From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Sat, 10 May 2025 18:32:00 +0000
Message-ID: <351158.rc2083264167@nixpkgs.nixlore.dev>
In-Reply-To: <351158.patch.17d3052d4884@nixpkgs.nixlore.dev>
References: <351158@nixpkgs.nixlore.dev> <351158.patch.17d3052d4884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351158#discussion_r2083264167
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -65,6 +65,108 @@ let
> [...]
> +      # find the versioning pattern that applies by looking for the first
> +      # major version newer than `majorVersion`, and picking the previous pattern
> +      patternIndex = lib.lists.findFirstIndex (
> +        { fromMajor, ... }: fromMajor > majorVersion
> +      ) (lib.length versionPatterns) versionPatterns;
> +
> +      validMinorVersions =
> +        if patternIndex == 0 then [ ] else (lib.elemAt versionPatterns (patternIndex - 1)).minor;

FWIW, this is terser and seems (at least to me) more straightforward:
```nix
      irregularMinorVersions = {
        "13" = [
          "07"
          "09"
          "10"
        ];
        "14" = [
          "02"
          "04"
          "10"
          "11"
          "12"
        ];
        "15" = [
          "04"
          "05"
          "06"
          "07"
          "08"
          "09"
        ];
        "17" = [
          "03"
          "09"
          "10"
        ];
        "21" = [
          "03"
          "05"
          "11"
        ];
      };

      validMinorVersions =
        irregularMinorVersions.${lib.head parts} or (
          if majorVersion >= 22 then
            [
              "05"
              "11"
            ]
          else if majorVersion >= 16 then
            [
              "03"
              "09"
            ]
          else
            [ ]
        );
```
