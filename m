From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umockdev: support libudev-zero
Date: Sun, 11 May 2025 09:21:16 +0000
Message-ID: <406111.rc2083463795@nixpkgs.nixlore.dev>
In-Reply-To: <406111.patch.16baaec109ce@nixpkgs.nixlore.dev>
References: <406111@nixpkgs.nixlore.dev> <406111.patch.16baaec109ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406111#discussion_r2083463795
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umockdev/package.nix b/pkgs/by-name/um/umockdev/package.nix
> @@ -65,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [
>      glib
> -    systemdMinimal
> +    (if withSystemd then systemdMinimal else udev)

Still looking for an answer to the question I asked in the previous submission: https://github.com/NixOS/nixpkgs/pull/405551#discussion_r2083252970
