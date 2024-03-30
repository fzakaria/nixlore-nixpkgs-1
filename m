From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: use pkgs.autoAddDriverRunpath
Date: Sat, 30 Mar 2024 22:21:52 +0000
Message-ID: <300300.rc1545504695@nixpkgs.nixlore.dev>
In-Reply-To: <300300.patch.0c765246bf16@nixpkgs.nixlore.dev>
References: <300300@nixpkgs.nixlore.dev> <300300.patch.0c765246bf16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300300#discussion_r1545504695
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -85,10 +86,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>        --replace '[bundle pathForResource:@"ggml-metal" ofType:@"metal"];' "@\"$out/bin/ggml-metal.metal\";"
>    '';
>  
> -  nativeBuildInputs = [ cmake ninja pkg-config git ]
> +  nativeBuildInputs = [ autoAddDriverRunpath cmake ninja pkg-config git ]

Side note: I think we could keep it conditional. E.g. ROCm should work entirely without any impure drivers. OpenCL and Vulkan probably link the respective xxx-loader libraries which already know about `driverLink`.
