From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.dyld: reinit at 1241.17
Date: Tue, 18 Feb 2025 16:23:24 +0000
Message-ID: <383137.rc1960089325@nixpkgs.nixlore.dev>
In-Reply-To: <383137.patch.9420d0686124@nixpkgs.nixlore.dev>
References: <383137@nixpkgs.nixlore.dev> <383137.patch.9420d0686124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383137#discussion_r1960089325
X-GitHub-Login: emilazy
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

I *think* these shouldn’t be required as of LLVM 19? Is this a bootstrap tools issue?

(Will check the rest later.)
