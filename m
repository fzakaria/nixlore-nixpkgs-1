From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-eco: added fetchpatch; modernize
Date: Sat, 25 May 2024 18:12:35 +0000
Message-ID: <314534.rc1614794674@nixpkgs.nixlore.dev>
In-Reply-To: <314534.patch.072363fc3e40@nixpkgs.nixlore.dev>
References: <314534@nixpkgs.nixlore.dev> <314534.patch.072363fc3e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314534#discussion_r1614794674
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-eco/package.nix b/pkgs/by-name/gh/gh-eco/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildGoModule {
> +  pname = "gh-eco";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "coloradocolby";
> +    repo = "gh-eco";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
