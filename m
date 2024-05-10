From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e1s: init at 1.0.34
Date: Fri, 10 May 2024 14:47:58 +0000
Message-ID: <310602.rc1596854587@nixpkgs.nixlore.dev>
In-Reply-To: <310602.patch.bd191d074868@nixpkgs.nixlore.dev>
References: <310602@nixpkgs.nixlore.dev> <310602.patch.bd191d074868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310602#discussion_r1596854587
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e1/e1s/package.nix b/pkgs/by-name/e1/e1s/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildGoModule rec {
> +  pname = "e1s";
> +  version = "1.0.34";
> +
> +  src = fetchFromGitHub {
> +    owner = "keidarcy";
> +    repo = "e1s";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
This is to make sure we're getting the tag and not the branch.
