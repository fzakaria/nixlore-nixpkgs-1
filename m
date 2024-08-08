From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Thu, 08 Aug 2024 00:25:58 +0000
Message-ID: <323927.rc1708208281@nixpkgs.nixlore.dev>
In-Reply-To: <323927.r2226432156@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.r2226432156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1708208281
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider/package.nix b/pkgs/by-name/ai/aider/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +let
> +  python3 = python311.override {
> +    self = python3;
> +    packageOverrides = _: super: { tree-sitter = super.tree-sitter0_21; };
> +  };
> +in
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "aider";

```suggestion
  pname = "aider-chat";
```
`aider` is a different package. Please rename it to `aider-chat`.
https://pypi.org/project/aider/
https://pypi.org/project/aider-chat/
