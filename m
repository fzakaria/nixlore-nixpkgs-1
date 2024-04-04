From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncyomi: init at 0.3.8
Date: Thu, 04 Apr 2024 22:40:32 +0000
Message-ID: <301155.rc1552538971@nixpkgs.nixlore.dev>
In-Reply-To: <301155.patch.8495135925ef@nixpkgs.nixlore.dev>
References: <301155@nixpkgs.nixlore.dev> <301155.patch.8495135925ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301155#discussion_r1552538971
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    outputHash = "sha256-YOmAgzs3tDvZLRgFLkj6CY88Fm5fxbpqCUhILc8n+6c=";
> +  };
> +
> +  nativeBuildInputs = [
> +    nodePackages.pnpm
> +  ];
> +
> +  ESBUILD_BINARY_PATH = lib.getExe (esbuild.override {

```suggestion
  env.ESBUILD_BINARY_PATH = lib.getExe (esbuild.override {
```

being explicit about which attrs are used just as envvars (rather than actual attrs) is helpful for anyone reading the code
