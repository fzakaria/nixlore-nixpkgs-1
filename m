From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Sat, 20 Apr 2024 19:44:02 +0000
Message-ID: <303682.rc1573383141@nixpkgs.nixlore.dev>
In-Reply-To: <303682.patch.7f8d9a6987df@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev> <303682.patch.7f8d9a6987df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#discussion_r1573383141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imgui/demo/default.nix b/pkgs/development/libraries/imgui/demo/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  inherit (imgui) version;
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [
> +    (imgui.override { withFeatures = lib.unique (imgui.withFeatures ++ [ "glfw" ]); })
> +  ];
> +
> +  src = "${imgui.src}/examples/example_glfw_opengl3";

```suggestion
```
