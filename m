From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Wed, 03 Apr 2024 04:48:44 +0000
Message-ID: <298388.rc1548907627@nixpkgs.nixlore.dev>
In-Reply-To: <298388.rc1545510480@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev> <298388.rc1545510480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#discussion_r1548907627
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix

> Why is it not necessary anymore to call the tensile build separately for each GPU generation and merge the results?

1. It shouldn't have been necessary in the first place.
2. The way of building separately for each architecture breaks when `sepArchitectures` is false (as probably implied by the name). Building architectures together fixed it.
