From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcp-proxy: init at 0.7.0
Date: Thu, 29 May 2025 08:18:39 +0000
Message-ID: <411908.rc2113458103@nixpkgs.nixlore.dev>
In-Reply-To: <411908.patch.1619f658b45a@nixpkgs.nixlore.dev>
References: <411908@nixpkgs.nixlore.dev> <411908.patch.1619f658b45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411908#discussion_r2113458103
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-proxy/package.nix b/pkgs/by-name/mc/mcp-proxy/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "An MCP server which proxies other MCP servers from stdio to SSE or from SSE to stdio.";
> +    homepage = "https://github.com/sparfenyuk/mcp-proxy";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ keyruu ];
> +  };

```suggestion
  meta = {
    description = "An MCP server which proxies other MCP servers from stdio to SSE or from SSE to stdio.";
    homepage = "https://github.com/sparfenyuk/mcp-proxy";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ keyruu ];
  };
```
Nit: Many committers tend to prefer not using `with lib;`
