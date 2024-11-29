From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Fri, 29 Nov 2024 17:52:36 +0000
Message-ID: <360151.rc1863821822@nixpkgs.nixlore.dev>
In-Reply-To: <360151.patch.90c8b98330cc@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev> <360151.patch.90c8b98330cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#discussion_r1863821822
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
> @@ -15331,15 +18252,91 @@
> [...]
> +            "url": "https://dl.google.com/android/repository/emulator-linux_x64-12658423.zip"
> +          },
> +          {
> +            "os": "macosx",
> +            "sha1": "88d045da40b76e9ff0893c4b477866bf0119ecd1",
> +            "size": 320263693,
> +            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-12658423.zip"
> +          },

I believe this will break things for people on `x86_64-darwin` 

in addition to updating the repo urls, we also need to adapt the script which generates `repo.json` to make a distinction between `x86_64-darwin` and `darwin_aarch64` and finally adapt the nix code [here](https://github.com/NixOS/nixpkgs/blob/74831549826cb12b58952e92b6827e2e2110b25f/pkgs/development/mobile/androidenv/compose-android-packages.nix#L30-L31) (and everywhere where the `os` variable is used), to choose the correct architecture for a package.
