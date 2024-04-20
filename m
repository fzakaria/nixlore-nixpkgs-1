From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Sat, 20 Apr 2024 22:53:23 +0000
Message-ID: <303682.rc1573452674@nixpkgs.nixlore.dev>
In-Reply-To: <303682.rc1573382671@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev> <303682.rc1573382671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#discussion_r1573452674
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

This is so as to keep phases agnostic of the hashes. I see no good reason to render the hashes into the scripts
