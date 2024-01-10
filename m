From: "Jingles52" <Jingles52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainflow: init at 5.11.0
Date: Wed, 10 Jan 2024 20:45:43 +0000
Message-ID: <278412.rc1447949276@nixpkgs.nixlore.dev>
In-Reply-To: <278412.rc1447911442@nixpkgs.nixlore.dev>
References: <278412@nixpkgs.nixlore.dev> <278412.rc1447911442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278412#discussion_r1447949276
X-GitHub-Login: Jingles52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brainflow/package.nix b/pkgs/by-name/br/brainflow/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      "cpp_package/build.cmake" \
> +      "src/ml/build.cmake" \
> +      "src/board_controller/openbci/ganglion_bglib/build.cmake" \
> +      "src/utils/bluetooth/build.cmake" \
> +      "src/board_controller/build.cmake" \
> +      "src/board_controller/neuromd/brainbit_bglib/build.cmake" \
> +      "src/board_controller/muse/muse_bglib/build.cmake" \
> +      "src/data_handler/build.cmake"; do

`find`/`sed` works, do you want to go with that?

```
    find . -type f -name 'build.cmake' -exec \
      sed -i 's/DESTINATION inc/DESTINATION include/g' {} \;
```
