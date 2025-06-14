From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-k8s-go: init at 0.3.5
Date: Sat, 14 Jun 2025 20:28:53 +0000
Message-ID: <416765.rc2147281187@nixpkgs.nixlore.dev>
In-Reply-To: <416765.patch.20dd05a4568e@nixpkgs.nixlore.dev>
References: <416765@nixpkgs.nixlore.dev> <416765.patch.20dd05a4568e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416765#discussion_r2147281187
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-k8s-go/package.nix b/pkgs/by-name/mc/mcp-k8s-go/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-6DKhcUwXBap7Ts+T46GJJxKS6LXTfScZZEQV0PhuVfQ=";
> +  };
> +
> +  # remove e2e tests
> +  postPatch = ''
> +    rm -rf main_test.go
> +  '';

Instead of removing test files manually, consider disabling the check phase with `doCheck = false;`. This makes packaging intent clearer and avoids modifying source.
```suggestion
  # Disable tests
  doCheck = false;
```
