From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: replace `binutils-unwrapped` override with `binutils-unwrapped-all-targets`
Date: Mon, 07 Oct 2024 03:00:55 +0000
Message-ID: <347001.rc1789404330@nixpkgs.nixlore.dev>
In-Reply-To: <347001.patch.4f8f36e5ad34@nixpkgs.nixlore.dev>
References: <347001@nixpkgs.nixlore.dev> <347001.patch.4f8f36e5ad34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347001#discussion_r1789404330
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/xen/default.nix b/pkgs/build-support/xen/default.nix
> @@ -298,7 +284,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ optionals withEFI [
>        "EFI_VENDOR=${vendor}"
>        "INSTALL_EFI_STRIP=1"
> -      "LD=${getExe efiBinutils}" # See the comment in the efiBinutils definition above.
> +      "LD=${getExe' binutils-unwrapped-all-targets "ld"}" # See the comment in the efiBinutils definition above.

Comment doesn’t make sense any more.
