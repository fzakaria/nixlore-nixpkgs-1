From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .editorconfig: Format .bash files like .sh
Date: Tue, 25 Feb 2025 04:57:01 +0000
Message-ID: <354885.rc1968907471@nixpkgs.nixlore.dev>
In-Reply-To: <354885.rc1968828182@nixpkgs.nixlore.dev>
References: <354885@nixpkgs.nixlore.dev> <354885.rc1968828182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354885#discussion_r1968907471
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/bootstrap-files/refresh-tarballs.bash b/maintainers/scripts/bootstrap-files/refresh-tarballs.bash
> @@ -232,50 +232,50 @@ for target in "${targets[@]}"; do
> [...]
> +                [[ $? -ne 0 ]] && die "Failed to get the hash for '$p'"
> +                sri=$(nix-hash --to-sri "sha256:$sha256")
> +                [[ $? -ne 0 ]] && die "Failed to convert '$sha256' hash to an SRI form"
> +            fi
> +
> +            # individual file entries
> +            cat <<EOF
> +$attr = import <nix/fetchurl.nix> {

whatever tool reformatted it reformatted over a `cat <<EOF` which is just wrong. this diff fixes the output.
```diff
diff --git a/maintainers/scripts/bootstrap-files/refresh-tarballs.bash b/maintainers/scripts/bootstrap-files/refresh-tarballs.bash
index 999215622dd2..7d0ff44c518e 100755
--- a/maintainers/scripts/bootstrap-files/refresh-tarballs.bash
+++ b/maintainers/scripts/bootstrap-files/refresh-tarballs.bash
@@ -264,14 +264,14 @@ EOF
 
             # individual file entries
             cat <<EOF
-$attr = import <nix/fetchurl.nix> {
+  $attr = import <nix/fetchurl.nix> {
     url = "http://tarballs.nixos.org/${s3_prefix}/${nixpkgs_revision}/$fname";
     hash = "${sri}";$(
     [[ -n ${executable_nix} ]] && printf "\n    %s" "${executable_nix}"
     [[ -n ${name_nix} ]]       && printf "\n    %s" "${name_nix}"
     [[ -n ${unpack_nix} ]]     && printf "\n    %s" "${unpack_nix}"
     )
-};
+  };
 EOF
     done
     # footer

```
