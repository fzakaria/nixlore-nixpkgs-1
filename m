From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Tue, 07 Nov 2023 17:31:00 +0000
Message-ID: <266099.rc1385296377@nixpkgs.nixlore.dev>
In-Reply-To: <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1385296377
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mujoco/default.nix b/pkgs/applications/science/robotics/mujoco/default.nix
> @@ -1,122 +1,230 @@
> [...]
> +      (let
> +        # E.g. 3.11.2 -> "311"
> +        pythonVersionMajorMinor = with lib.strings;
> +          with lib.lists;
> +          concatStrings (reverseList
> +            (drop 1 (reverseList (splitString "." python3.version))));
> +      in ''
> +        sed -i '140d;141d;142d;143d;173d;174d;175d;176d' mujoco/CMakeLists.txt # abseil, eigen

This removes
```
  GIT_REPO
  https://github.com/abseil/abseil-cpp
  GIT_TAG
  fb3621f4f897824c0dbe0615fa94543df6192f30 # LTS 20230802.1
```
and similar for abseil and eigen.

There is probably a cleaner call.
