From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgssglue: 0.4 -> 0.9; build from source
Date: Fri, 26 Jul 2024 08:56:34 +0000
Message-ID: <330095.rc1692734313@nixpkgs.nixlore.dev>
In-Reply-To: <330095.rc1692731994@nixpkgs.nixlore.dev>
References: <330095@nixpkgs.nixlore.dev> <330095.rc1692731994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330095#discussion_r1692734313
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgssglue/default.nix b/pkgs/development/libraries/libgssglue/default.nix
> @@ -1,14 +1,26 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "http://www.citi.umich.edu/projects/nfsv4/linux/libgssglue/${pname}-${version}.tar.gz";
> -    sha256 = "0fh475kxzlabwz30wz3bf7i8kfqiqzhfahayx3jj79rba1sily9z";
> +  src = fetchFromGitLab {
> +    owner = "gsasl";
> +    repo = "libgssglue";
> +    rev = "tags/debian/${finalAttrs.version}";

oh hash caching got me again
