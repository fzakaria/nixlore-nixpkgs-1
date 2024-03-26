From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pureref: download source automatically
Date: Tue, 26 Mar 2024 00:38:21 +0000
Message-ID: <270689.rc1538434265@nixpkgs.nixlore.dev>
In-Reply-To: <270689.patch.d3f916b237e5@nixpkgs.nixlore.dev>
References: <270689@nixpkgs.nixlore.dev> <270689.patch.d3f916b237e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270689#discussion_r1538434265
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pureref/default.nix b/pkgs/applications/graphics/pureref/default.nix
> @@ -1,14 +1,17 @@
> [...]
> -    name = "PureRef-${version}_x64.Appimage";
> -    sha256 = "05naywdgykqrsgc3xybskr418cyvbx7vqs994yv9w8zf98gxvbvm";
> -    url = "https://www.pureref.com/download.php";
> -  };
> +  src = runCommand "PureRef-${version}_x64.Appimage" {
> +    buildInputs = [ curl gnugrep cacert ];
> +    outputHashAlgo = "sha256";
> +    outputHash = "05naywdgykqrsgc3xybskr418cyvbx7vqs994yv9w8zf98gxvbvm";

```suggestion
    outputHash = "sha256-da/dH0ruI562JylpvE9f2zMUSJ56+T7Y0xlP/xr3yhY=";
```
using SRI hash (preferred)
