From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainflow: init at 5.11.0
Date: Sat, 03 Feb 2024 16:46:21 +0000
Message-ID: <278412.rc1477096670@nixpkgs.nixlore.dev>
In-Reply-To: <278412.patch.abd2b214bbf6@nixpkgs.nixlore.dev>
References: <278412@nixpkgs.nixlore.dev> <278412.patch.abd2b214bbf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278412#discussion_r1477096670
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brainflow/package.nix b/pkgs/by-name/br/brainflow/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      "src/board_controller/openbci/ganglion_bglib/build.cmake" \
> +      "src/utils/bluetooth/build.cmake" \
> +      "src/board_controller/build.cmake" \
> +      "src/board_controller/neuromd/brainbit_bglib/build.cmake" \
> +      "src/board_controller/muse/muse_bglib/build.cmake" \
> +      "src/data_handler/build.cmake"; do
> +        substituteInPlace "$file" \
> +          --replace "DESTINATION inc" "DESTINATION include"

```suggestion
          --replace-fail "DESTINATION inc" "DESTINATION include"
```
