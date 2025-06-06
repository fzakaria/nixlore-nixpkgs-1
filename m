From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-grafana: init at 0.4.2
Date: Fri, 06 Jun 2025 21:43:20 +0000
Message-ID: <414556.rc2132941955@nixpkgs.nixlore.dev>
In-Reply-To: <414556.patch.231e7bf148b4@nixpkgs.nixlore.dev>
References: <414556@nixpkgs.nixlore.dev> <414556.patch.231e7bf148b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414556#discussion_r2132941955
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-grafana/package.nix b/pkgs/by-name/mc/mcp-grafana/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "mcp-grafana";
> +  version = "0.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "grafana";
> +    repo = "mcp-grafana";
> +    rev = "v${finalAttrs.version}";

`tag` is usually preferred for `fetchFromGithub` over `rev` where applicable to avoid accidentally fetching a branch of the same name

```nix
tag = "v${finalAttrs.version}";
```
