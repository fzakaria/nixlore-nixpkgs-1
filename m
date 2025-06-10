From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcp-proxy: init at 0.7.0
Date: Tue, 10 Jun 2025 07:52:16 +0000
Message-ID: <411908.rc2137171218@nixpkgs.nixlore.dev>
In-Reply-To: <411908.rc2135809153@nixpkgs.nixlore.dev>
References: <411908@nixpkgs.nixlore.dev> <411908.rc2135809153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411908#discussion_r2137171218
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-proxy/package.nix b/pkgs/by-name/mc/mcp-proxy/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  build-system = [ python3Packages.setuptools ];
> +
> +  dependencies = with python3Packages; [
> +    uvicorn
> +    mcp
> +  ];
> +

This is to make pytest really run to ensure that the program is functional to some extent. Python is just a scripting language, for example it won't tell you it cannot link against a dependency to prompt you that it's incompatible. pyproject will check dependency version, but the upstream may not be complete in this regard, nor may it foresee future abi breakages. So we must try to test every python app and module to ensure that it can really run.
