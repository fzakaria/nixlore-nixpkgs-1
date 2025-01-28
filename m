From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use fetchCargoVendor for wasm-bindgen-cli
Date: Tue, 28 Jan 2025 18:16:58 +0000
Message-ID: <377534.rc1932654455@nixpkgs.nixlore.dev>
In-Reply-To: <377534.patch.42ddad0e5841@nixpkgs.nixlore.dev>
References: <377534@nixpkgs.nixlore.dev> <377534.patch.42ddad0e5841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377534#discussion_r1932654455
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

Is keeping this around as an alias a good idea? Seems like it's just a footgun to make accidental bumps easier.
