From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numactl: Apply memory corruption fix
Date: Sun, 20 Oct 2024 21:09:50 +0000
Message-ID: <347766.rc1807943598@nixpkgs.nixlore.dev>
In-Reply-To: <347766.patch.ba99a7b1efac@nixpkgs.nixlore.dev>
References: <347766@nixpkgs.nixlore.dev> <347766.patch.ba99a7b1efac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347766#discussion_r1807943598
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/numactl/default.nix b/pkgs/os-specific/linux/numactl/default.nix
> @@ -11,6 +11,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-ry29RUNa0Hv5gIhy2RTVT94mHhgfdIwb5aqjBycxxj0=";
>    };
>  
> +  patches = [
> +    # Fix for memory corruption in set_nodemask_size
> +    (fetchpatch {
> +      url = "https://github.com/${pname}/${pname}/commit/f9deba0c8404529772468d6dd01389f7dbfa5ba9.patch";

I'd suggest avoiding `pname` in fetchers.

See https://github.com/NixOS/nixpkgs/issues/277994
