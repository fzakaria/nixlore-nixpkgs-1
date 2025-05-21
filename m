From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numcpp: 2.13.0 -> 2.14.1
Date: Wed, 21 May 2025 08:52:20 +0000
Message-ID: <408834.rc2099743068@nixpkgs.nixlore.dev>
In-Reply-To: <408834.patch.dfd3a4fa2aa3@nixpkgs.nixlore.dev>
References: <408834@nixpkgs.nixlore.dev> <408834.patch.dfd3a4fa2aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408834#discussion_r2099743068
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numcpp/package.nix b/pkgs/by-name/nu/numcpp/package.nix
> @@ -9,15 +9,19 @@
> [...]
> -    rev = "Version_${finalAttrs.version}";
> -    hash = "sha256-+2xd8GNMSKPz801lfMAcHIkmidKd+xM8YblkdFj3HZk=";
> +    tag = "Version_${finalAttrs.version}";
> +    hash = "sha256-8ghHTRneLeiFgzF9zHFjFu46qopc3l2Svku1H06XQTw=";
>    };
>  
> +  postPatch = ''
> +    sed -i '1i cmake_policy(SET CMP0004 OLD)' test/pytest/src/CMakeLists.txt

I think this will fail once we update to CMake 4 ([doc](https://cmake.org/cmake/help/latest/policy/CMP0004.html)). Unfortunately it is not obvious to me how the issue could be fixed properly.
