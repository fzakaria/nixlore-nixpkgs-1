From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-k8s-go: init at 0.3.5
Date: Sat, 14 Jun 2025 20:28:53 +0000
Message-ID: <416765.rc2147281196@nixpkgs.nixlore.dev>
In-Reply-To: <416765.patch.20dd05a4568e@nixpkgs.nixlore.dev>
References: <416765@nixpkgs.nixlore.dev> <416765.patch.20dd05a4568e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416765#discussion_r2147281196
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-k8s-go/package.nix b/pkgs/by-name/mc/mcp-k8s-go/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "MCP server connecting to Kubernetes";
> +    homepage = "https://github.com/strowk/mcp-k8s-go";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ pilz ];

The `mainProgram` meta attribute is not recognized by Nixpkgs and will be ignored. Remove it or use `passthru` to expose the binary name if needed.
```suggestion
    maintainers = with lib.maintainers; [ pilz ];
  };

  passthru = {
```
