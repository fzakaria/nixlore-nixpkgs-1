From: "arduano" <arduano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-language-server: init at 1.0.8
Date: Mon, 08 Apr 2024 05:29:28 +0000
Message-ID: <301730.rc1555241504@nixpkgs.nixlore.dev>
In-Reply-To: <301730.patch.ef0d7b755bbf@nixpkgs.nixlore.dev>
References: <301730@nixpkgs.nixlore.dev> <301730.patch.ef0d7b755bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301730#discussion_r1555241504
X-GitHub-Login: arduano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-language-server/package.nix b/pkgs/by-name/sp/spectral-language-server/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  # Instead of the build script that spectral-language-server provides (ref: https://github.com/luizcorreia/spectral-language-server/blob/master/script/vscode-spectral-build.sh), we build vscode-spectral manually.
> +  vscodeSpectral = buildNpmPackage rec {
> +    pname = "vscode-spectral";
> +    version = "1.1.2";
> +
> +    src = fetchFromGitHub {
> +      owner = "stoplightio";
> +      repo = pname;

```suggestion
      repo = "vscode-spectral";
```
backrefrencing pname is discouraged, see https://github.com/NixOS/nixpkgs/issues/277994
