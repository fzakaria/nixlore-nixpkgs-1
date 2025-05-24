From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-get-all: init at 1.4.1
Date: Sat, 24 May 2025 22:21:36 +0000
Message-ID: <409704.rc2105982257@nixpkgs.nixlore.dev>
In-Reply-To: <409704.patch.1b37ac5f3a45@nixpkgs.nixlore.dev>
References: <409704@nixpkgs.nixlore.dev> <409704.patch.1b37ac5f3a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409704#discussion_r2105982257
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-get-all/package.nix b/pkgs/by-name/ku/kubectl-get-all/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "kubectl-get-all";
> +  version = "1.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "stackitcloud";
> +    repo = "kubectl-get-all";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
