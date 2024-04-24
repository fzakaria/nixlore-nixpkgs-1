From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] private-gpt: init at 0.5.0
Date: Wed, 24 Apr 2024 13:07:09 +0000
Message-ID: <305586.rc1577853773@nixpkgs.nixlore.dev>
In-Reply-To: <305586.patch.0a3301fd910c@nixpkgs.nixlore.dev>
References: <305586@nixpkgs.nixlore.dev> <305586.patch.0a3301fd910c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305586#discussion_r1577853773
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/private-gpt/package.nix b/pkgs/by-name/pr/private-gpt/package.nix
> @@ -0,0 +1,15 @@
> +{ python3Packages
> +, makeBinaryWrapper
> +}:
> +
> +python3Packages.toPythonApplication (python3Packages.private-gpt.overrideAttrs (oldAttrs: {
> +  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ makeBinaryWrapper ];
> +
> +  passthru.cl100k_base.tiktoken = python3Packages.private-gpt.cl100k_base.tiktoken;

this should get inherited.
```suggestion
```
