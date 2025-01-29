From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use fetchCargoVendor for wasm-bindgen-cli
Date: Wed, 29 Jan 2025 17:40:01 +0000
Message-ID: <377534.rc1934320401@nixpkgs.nixlore.dev>
In-Reply-To: <377534.rc1932654455@nixpkgs.nixlore.dev>
References: <377534@nixpkgs.nixlore.dev> <377534.rc1932654455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377534#discussion_r1934320401
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5353,6 +5353,10 @@ with pkgs;
>  
>    webassemblyjs-cli = nodePackages."@webassemblyjs/cli-1.11.1";
>    webassemblyjs-repl = nodePackages."@webassemblyjs/repl-1.11.1";
> +
> +  buildWasmBindgenCli = callPackage ../build-support/wasm-bindgen-cli { };
> +  wasm-bindgen-cli = wasm-bindgen-cli_0_2_100;

It's probably a better place philosophically, but it seems more likely to me that eventually someone will forget to bump it. I'm not sure an ideal place exists given the lack of precedent (I know about), so anything is probably fine as long as it goes away eventually.
