From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pureref: download source automatically
Date: Tue, 26 Mar 2024 00:40:15 +0000
Message-ID: <270689.rc1538438240@nixpkgs.nixlore.dev>
In-Reply-To: <270689.patch.d3f916b237e5@nixpkgs.nixlore.dev>
References: <270689@nixpkgs.nixlore.dev> <270689.patch.d3f916b237e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270689#discussion_r1538438240
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pureref/default.nix b/pkgs/applications/graphics/pureref/default.nix
> @@ -1,14 +1,17 @@
> [...]
>  
> -  src = requireFile {
> -    name = "PureRef-${version}_x64.Appimage";
> -    sha256 = "05naywdgykqrsgc3xybskr418cyvbx7vqs994yv9w8zf98gxvbvm";
> -    url = "https://www.pureref.com/download.php";
> -  };
> +  src = runCommand "PureRef-${version}_x64.Appimage" {
> +    buildInputs = [ curl gnugrep cacert ];

```suggestion
    nativeBuildInputs = [ curl gnugrep cacert ];
```
curl and grep are binaries, and cacert needs to be in `nativeBuildInputs` for the nix setup hook
