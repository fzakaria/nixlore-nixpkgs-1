From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Sun, 21 Jul 2024 19:45:26 +0000
Message-ID: <326272.rc1685801464@nixpkgs.nixlore.dev>
In-Reply-To: <326272.rc1685732416@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev> <326272.rc1685732416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#discussion_r1685801464
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      mkdir $out
> +      cp -r . $out
> +    '';
> +  };
> +
> +  # wraps `fopen()` for finding firmware files
> +  wrapperLibName = "wrapper-lib.so";
> +  wrapperLib = stdenv.mkDerivation {

Just for future reference: The technique on which `--rename-dynamic-symbols` is based on is described [here](https://tapesoftware.net/replace-symbol/) (also referenced in my code). The rough idea is explained under the heading **patchelf --replace-symbol**. Also, I just realized that the page mentions that this approach is less invasive than `LD_PRELOAD` (under the heading **Advantages**).

So, for now I'll leave it with the current implementation via the wrapper-library and mark this conversation as resolved.
