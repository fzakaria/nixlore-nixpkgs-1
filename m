From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcp-proxy: init at 0.7.0
Date: Sun, 08 Jun 2025 16:55:06 +0000
Message-ID: <411908.rc2134768602@nixpkgs.nixlore.dev>
In-Reply-To: <411908.patch.1619f658b45a@nixpkgs.nixlore.dev>
References: <411908@nixpkgs.nixlore.dev> <411908.patch.1619f658b45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411908#discussion_r2134768602
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-proxy/package.nix b/pkgs/by-name/mc/mcp-proxy/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pyproject = true;
> +
> +  nativeBuildInputs = [ python3Packages.setuptools ];
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    uvicorn
> +    mcp
> +  ];

```suggestion
  build-system = [ python3Packages.setuptools ];

  dependencies = with python3Packages; [
    uvicorn
    mcp
  ];
```
