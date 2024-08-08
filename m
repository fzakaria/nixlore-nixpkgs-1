From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Thu, 08 Aug 2024 00:07:33 +0000
Message-ID: <323927.rc1708169074@nixpkgs.nixlore.dev>
In-Reply-To: <323927@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1708169074
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider/package.nix b/pkgs/by-name/ai/aider/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  git,
> +  portaudio,
> +}:
> +
> +let
> +  python3 = python311.override {
> +    self = python3;
> +    packageOverrides = _: super: { tree-sitter = super.tree-sitter0_21; };

```suggestion
    packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
```

due to https://github.com/NixOS/nixpkgs/pull/332747/commits/345473954a782869d97be41ee2723223aae9d274
