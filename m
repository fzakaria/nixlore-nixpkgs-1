From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.esper: init at 3.2
Date: Wed, 15 May 2024 07:31:02 +0000
Message-ID: <311759.rc1601107636@nixpkgs.nixlore.dev>
In-Reply-To: <311759.patch.7c63311f4525@nixpkgs.nixlore.dev>
References: <311759@nixpkgs.nixlore.dev> <311759.patch.7c63311f4525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311759#discussion_r1601107636
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esper/default.nix b/pkgs/development/python-modules/esper/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "esper";
> +  version = "3.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "benmoran56";
> +    repo = "esper";
> +    rev = "v${version}";

Avoid branch/tag confusion, especially useful for batch updates.

```suggestion
    rev = "refs/tags/v${version}";
```
