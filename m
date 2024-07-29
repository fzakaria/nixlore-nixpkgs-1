From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Mon, 29 Jul 2024 14:44:52 +0000
Message-ID: <328247.rc1695366867@nixpkgs.nixlore.dev>
In-Reply-To: <328247.rc1695330394@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev> <328247.rc1695330394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1695366867
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -1,106 +1,56 @@
> [...]
> -
> -      # Already defined in llvm, when built with -DLLVM_INSTALL_UTILS
> -      substituteInPlace bin/CMakeLists.txt \
> -        --replace "add_subdirectory(FileCheck)" ""
> +        --replace-fail "get_json_package_info(), get_pybind11_package_info()" ""\
> +        --replace-fail "get_pybind11_package_info(), get_llvm_package_info()" ""\
> +        --replace-fail 'packages += ["triton/profiler"]' ""\
> +        --replace-fail "curr_version != version" "False"

afaik I should be able to remove line 48, but the other two are still needed I guess. I'll have to chech that later.
