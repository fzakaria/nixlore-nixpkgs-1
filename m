From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgsf: fix build with libxml2 2.13
Date: Sat, 20 Jul 2024 07:08:54 +0000
Message-ID: <328597.rc1685290726@nixpkgs.nixlore.dev>
In-Reply-To: <328597.rc1685281334@nixpkgs.nixlore.dev>
References: <328597@nixpkgs.nixlore.dev> <328597.rc1685281334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328597#discussion_r1685290726
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgsf/default.nix b/pkgs/development/libraries/libgsf/default.nix
> @@ -31,6 +32,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-uSi2/pZiST07YutU8SHNoY2LifEQhohQeyaH9spyG2s=";
>    };
>  
> +  patches = [
> +    # Conditionally uses nanohttp if available. Fixes build with libxml2 2.13
> +    (fetchpatch2 {

GitLab doesn’t support `?full_index=1`, but using `.diff` instead of `.patch` appears to have the same effect. I’ll switch it to `.diff`. (Edit: Done. I also updated the comment.)
