From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numactl: Apply memory corruption fix
Date: Mon, 21 Oct 2024 12:17:11 +0000
Message-ID: <347766.rc1808683476@nixpkgs.nixlore.dev>
In-Reply-To: <347766.rc1807943598@nixpkgs.nixlore.dev>
References: <347766@nixpkgs.nixlore.dev> <347766.rc1807943598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347766#discussion_r1808683476
X-GitHub-Login: illdefined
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

Thank you! I applied your suggestion and I’ll keep that in mind for future submissions.
