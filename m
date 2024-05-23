From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Thu, 23 May 2024 11:33:09 +0000
Message-ID: <303682.rc1611514143@nixpkgs.nixlore.dev>
In-Reply-To: <303682.rc1573382671@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev> <303682.rc1573382671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#discussion_r1611514143
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/implot/package.nix b/pkgs/by-name/im/implot/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "implot";
> +    rev = "v${version}";
> +    hash = "sha256-/wkVsgz3wiUVZBCgRl2iDD6GWb+AoHN+u0aeqHHgem0=";
> +  };
> +
> +  cmakeRules = "${vcpkg.src}/ports/implot";
> +  postPatch = ''
> +    cp "$cmakeRules"/CMakeLists.txt ./

Introducing the auxiliary variable like this gives the opportunity to `implot.overrideAttrs (_: { cmakeRules = ./my-custom-cmake; })` which otherwise would require a careful surgery on the `postPatch`. I've been following a similar pattern outside the tree and thought it wouldn't do harm to do the same here.

>  an anti pattern we try to avoid.

Yesssss setup-hooks are an anti-pattern, let's make nix evaluation faster and abolish setup hooks 😆
