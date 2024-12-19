From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.32.08 -> 6.34.00
Date: Thu, 19 Dec 2024 02:57:29 +0000
Message-ID: <342062.rc1891069694@nixpkgs.nixlore.dev>
In-Reply-To: <342062.rc1890910797@nixpkgs.nixlore.dev>
References: <342062@nixpkgs.nixlore.dev> <342062.rc1890910797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342062#discussion_r1891069694
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -81,37 +81,37 @@ stdenv.mkDerivation rec {
>      pkg-config
>      git
>    ];
> -  propagatedBuildInputs = [ nlohmann_json ];

Yes, this is REve being used in DD4hep. Looks like they got burnt by the change in behaviour: https://github.com/AIDASoft/DD4hep/commit/bf69d07c6414a4a0d03bae02546ac2d2dcd7f30b

For a typical nixpkgs package, I would expect that, if some feature exposed by the package, the transient dependencies would be provided by default.

Also want to check with you. Looking at https://github.com/root-project/root/blob/a4a2590c97a1f31f254bfa112f8f4f5326264d51/graf3d/eve7/CMakeLists.txt#L144-L148, it looks like with `builtin_nlohmannjson=ON` the include path is either privated or propagated elsewhere implicitly. Is it really part of Eve's API?
