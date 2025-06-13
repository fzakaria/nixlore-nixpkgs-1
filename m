From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-mcp-server: init at 0.2.2
Date: Fri, 13 Jun 2025 19:49:45 +0000
Message-ID: <414579.rc2145988281@nixpkgs.nixlore.dev>
In-Reply-To: <414579.patch.258051955b50@nixpkgs.nixlore.dev>
References: <414579@nixpkgs.nixlore.dev> <414579.patch.258051955b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414579#discussion_r2145988281
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform-mcp-server/package.nix b/pkgs/by-name/te/terraform-mcp-server/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "terraform-mcp-server";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-HYiA0Mfp87czQShiXbS+y20yQzxTn0+hfM0M1kLFZFM=";
> +  };
> +
> +  # remove the end-to-end tests because it would require docker
> +  # https://github.com/hashicorp/terraform-mcp-server/tree/main/e2e
> +  postPatch = ''

[nitpick] Using inline `rm` and `sed` in `postPatch` can be brittle; consider adding a dedicated patch file in `patches` and applying it in `patchPhase` for clarity and easier future maintenance.
