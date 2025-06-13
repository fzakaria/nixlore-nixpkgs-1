From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-grafana: init at 0.4.2
Date: Fri, 13 Jun 2025 19:48:55 +0000
Message-ID: <414556.rc2145985156@nixpkgs.nixlore.dev>
In-Reply-To: <414556.patch.231e7bf148b4@nixpkgs.nixlore.dev>
References: <414556@nixpkgs.nixlore.dev> <414556.patch.231e7bf148b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414556#discussion_r2145985156
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-grafana/package.nix b/pkgs/by-name/mc/mcp-grafana/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "grafana";
> +    repo = "mcp-grafana";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-3w6xnDAcuDMZPr6lGGh0FpcyG2fRpkeVcJlZMdszu/g=";
> +  };
> +
> +  vendorHash = "sha256-61nn/p6Un+uHuPK4hipJ3A2DhAEqpWTGefM8ENAOP1E=";

Change `vendorHash` to `vendorSha256` so that `buildGoModule` picks up the vendored dependencies properly.
```suggestion
  vendorSha256 = "sha256-61nn/p6Un+uHuPK4hipJ3A2DhAEqpWTGefM8ENAOP1E=";
```
