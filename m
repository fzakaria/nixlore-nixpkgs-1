From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-mcp-server: init at 0.2.2
Date: Fri, 13 Jun 2025 19:49:44 +0000
Message-ID: <414579.rc2145988261@nixpkgs.nixlore.dev>
In-Reply-To: <414579.patch.258051955b50@nixpkgs.nixlore.dev>
References: <414579@nixpkgs.nixlore.dev> <414579.patch.258051955b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414579#discussion_r2145988261
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform-mcp-server/package.nix b/pkgs/by-name/te/terraform-mcp-server/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  # remove the end-to-end tests because it would require docker
> +  # https://github.com/hashicorp/terraform-mcp-server/tree/main/e2e
> +  postPatch = ''
> +    rm -rf ./e2e
> +    sed -i '/^test-e2e:/,/^\t.*e2e$/d' Makefile
> +  '';
> +
> +  vendorHash = "sha256-QQjzJJhF50K6DuYWSobt/WX2g02xWOVzc/MoE876xTw=";

The attribute should be named `vendorSha256` instead of `vendorHash` so that `buildGoModule` picks up the checksum correctly.
```suggestion
  vendorSha256 = "sha256-QQjzJJhF50K6DuYWSobt/WX2g02xWOVzc/MoE876xTw=";
```
