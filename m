From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Thu, 21 Nov 2024 20:16:56 +0000
Message-ID: <356831.rc1852814921@nixpkgs.nixlore.dev>
In-Reply-To: <356831.patch.93b76d511e39@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev> <356831.patch.93b76d511e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#discussion_r1852814921
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/matlab/fetcher.nix b/pkgs/applications/science/math/matlab/fetcher.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  dontFixup = true;
> +
> +  # The MATLAB installation isn't 100% deterministic due to how the classpath.txt file is generated.
> +  # But mpm download does appear to be deterministic. So create a fixed output derivation from the
> +  # downloaded files, and then run the installer.
> +  outputHashAlgo = "sha256";

The `hash` attribute is meant to be algorithm-agnostic wherever possible. That's the purpose of the tree-wide migration from `sha256 =` to `hash =` in Nixpkgs.

```suggestion
  outputHashAlgo = lib.optionalString (hash == "") "sha256";
```
