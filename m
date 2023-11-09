From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Thu, 09 Nov 2023 02:05:44 +0000
Message-ID: <266099.rc1387399093@nixpkgs.nixlore.dev>
In-Reply-To: <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1387399093
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    # Use non-system eigen3, lodepng, abseil: Remove mirror info and prefill
> +    # dependency directory. $build from setuptools.
> +    (let
> +      # E.g. 3.11.2 -> "311"
> +      pythonVersionMajorMinor = with lib.strings;
> +        with lib.lists;
> +        concatStrings
> +        (reverseList (drop 1 (reverseList (splitString "." python3.version))));

```suggestion
      pythonVersionMajorMinor = with lib.versions; "${major pythonVersion}${minor pythonVersion}";
```
something like this ought to do the trick. check out [lib.versions](https://github.com/NixOS/nixpkgs/blob/master/lib/versions.nix) for other helpy helpers
