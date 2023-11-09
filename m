From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Thu, 09 Nov 2023 01:49:41 +0000
Message-ID: <266099.rc1387389070@nixpkgs.nixlore.dev>
In-Reply-To: <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1387389070
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    (let
> +      # E.g. 3.11.2 -> "311"
> +      pythonVersionMajorMinor = with lib.strings;
> +        with lib.lists;
> +        concatStrings
> +        (reverseList (drop 1 (reverseList (splitString "." python3.version))));
> +    in ''
> +      sed -i '140d;141d;142d;143d;173d;174d;175d;176d' mujoco/CMakeLists.txt # abseil, eigen

same comment here re sed'ing with line numbers
