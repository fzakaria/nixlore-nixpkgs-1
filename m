From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-node-client: init at 5.3.0
Date: Wed, 13 Nov 2024 14:42:44 +0000
Message-ID: <317333.rc1840455918@nixpkgs.nixlore.dev>
In-Reply-To: <317333.patch.159c8401016a@nixpkgs.nixlore.dev>
References: <317333@nixpkgs.nixlore.dev> <317333.patch.159c8401016a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317333#discussion_r1840455918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-node-client/package.nix b/pkgs/by-name/ne/neovim-node-client/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "5.3.0";
> +  src = fetchFromGitHub {
> +    owner = "neovim";
> +    repo = "node-client";
> +    rev = "02a5fdef8e3ec2812d295981db38dbccf82e0728";
> +    hash = "sha256-0vPw2hCGUDepSpF1gp/lI71EgwGsCSnw7ePP7ElHsTQ=";
> +  };
> +  npmDeps = fetchNpmDeps {

```suggestion
  version = "5.3.0";

  src = fetchFromGitHub {
    owner = "neovim";
    repo = "node-client";
    rev = "v${version}";
    hash = "sha256-0vPw2hCGUDepSpF1gp/lI71EgwGsCSnw7ePP7ElHsTQ=";
  };

  npmDeps = fetchNpmDeps {
```
