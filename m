From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: patch to fix unlocking encrypted fs at boot with bcachefs-tools-1.7.0
Date: Fri, 10 May 2024 05:37:19 +0000
Message-ID: <310504.rc1596282118@nixpkgs.nixlore.dev>
In-Reply-To: <310504.patch.20362ae38f86@nixpkgs.nixlore.dev>
References: <310504@nixpkgs.nixlore.dev> <310504.patch.20362ae38f86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310504#discussion_r1596282118
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -72,6 +73,11 @@ stdenv.mkDerivation (finalAttrs: {
>    # FIXME: Try enabling this once the default linux kernel is at least 6.7
>    doCheck = false; # needs bcachefs module loaded on builder
>  
> +  patches = [ (fetchpatch {
> +    url = "https://github.com/koverstreet/bcachefs-tools/commit/38b0cb721d2a35f5a4af429bc7bd367461f2fa26.patch";
> +    sha256 = "sha256-/9reye+Qoa+EMkS+wfdX+KwDeLHHJ/S+Qm7sWl0MtqM=";

```suggestion
    hash = "sha256-/9reye+Qoa+EMkS+wfdX+KwDeLHHJ/S+Qm7sWl0MtqM=";
```
