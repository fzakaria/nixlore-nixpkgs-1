From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.dyld: reinit at 1241.17
Date: Wed, 19 Feb 2025 13:47:43 +0000
Message-ID: <383137.rc1961714211@nixpkgs.nixlore.dev>
In-Reply-To: <383137.rc1960089325@nixpkgs.nixlore.dev>
References: <383137@nixpkgs.nixlore.dev> <383137.rc1960089325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383137#discussion_r1961714211
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/dyld/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/dyld/meson.build.in
> @@ -0,0 +1,205 @@
> [...]
> +    'c', 'cpp',
> +    default_options : { 'cpp_std': 'c++20' },
> +    version : '@version@'
> +)
> +add_project_arguments(
> +    # Prevent build failures due to these targets not being defined
> +    '-DTARGET_OS_BRIDGE=0',
> +    '-DTARGET_OS_EXCLAVEKIT=0',

From what I can tell, the PRs to define `TARGET_OS` macros did not include BridgeOS or ExclaveKit.

See https://github.com/llvm/llvm-project/pull/74676 and https://github.com/llvm/llvm-project/pull/82833; and also:
* https://github.com/llvm/llvm-project/blob/release/19.x/clang/include/clang/Basic/TargetOSMacros.def
