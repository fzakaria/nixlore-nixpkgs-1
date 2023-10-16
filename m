From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmix_5: init at 5.0.1, {ucx,ucc,openmpi}: add rocm support
Date: Mon, 16 Oct 2023 15:40:28 +0000
Message-ID: <261315.rc1360877193@nixpkgs.nixlore.dev>
In-Reply-To: <261315.patch.0eff748a72c1@nixpkgs.nixlore.dev>
References: <261315@nixpkgs.nixlore.dev> <261315.patch.0eff748a72c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261315#discussion_r1360877193
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -48,6 +58,8 @@ in stdenv.mkDerivation rec {
>    buildInputs = [ zlib ]
>      ++ lib.optionals stdenv.isLinux [ libnl numactl pmix ucx ]
>      ++ lib.optionals cudaSupport [ cudatoolkit ]
> +    ++ lib.optionals rocmSupport rocmList
> +    ++ lib.optionals (rocmSupport || cudaSupport) [ ucc ]

I think you can always enable it on Linux (just put it next to ucc).
