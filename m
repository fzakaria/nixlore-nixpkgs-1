From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Thu, 23 May 2024 11:44:08 +0000
Message-ID: <303682.rc1611535566@nixpkgs.nixlore.dev>
In-Reply-To: <303682.rc1573382671@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev> <303682.rc1573382671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#discussion_r1611535566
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

That's an option, but it's not really any better than eliminating the template rendering and treating `postPatch` as a normal setup hook

EDIT: Note also, this would still require the auxiliary variable
