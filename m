From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: 29.1 -> 29.4
Date: Sun, 06 Apr 2025 05:54:09 +0000
Message-ID: <396416.rc2030046753@nixpkgs.nixlore.dev>
In-Reply-To: <396416.patch.86733544de4f@nixpkgs.nixlore.dev>
References: <396416@nixpkgs.nixlore.dev> <396416.patch.86733544de4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396416#discussion_r2030046753
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -120,40 +120,15 @@ in
> [...]
>      variant = "macport";
> -    rev = "emacs-29.1-mac-10.0";
> -    hash = "sha256-TE829qJdPjeOQ+kD0SfyO8d5YpJjBge/g+nScwj+XVU=";
> +    rev = "emacs-29.4-mac-10.1";
> +    hash = "sha256-8OQ+fon9tclbh/eUJ09uqKfMaz9M77QnLIp2R8QB6Ic=";
> +    patches = _: [
> +      ./CVE-2024-53920.patch
> +      ./CVE-2025-1244.patch

Vendoring patches in Nixpkgs is a last resort.  If it possible, we should fetch patches instead.  See my comment [here](https://github.com/NixOS/nixpkgs/pull/393512#discussion_r2020045761) for more info.
