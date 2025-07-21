From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] renode: use buildDotnetModule
Date: Mon, 21 Jul 2025 11:35:59 +0000
Message-ID: <419116.rc2218928172@nixpkgs.nixlore.dev>
In-Reply-To: <419116.r3037679159@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev> <419116.r3037679159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116#discussion_r2218928172
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/common.nix b/pkgs/by-name/re/renode/common.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "renode";
> +    repo = "renode";
> +    rev = rev;
> +    hash = hash;
> +    fetchSubmodules = true;
> +  };

You are missing the Python Robot Framework from your work dependency. You can check the binary original recipe and likely extract it to another dependency file, allowing you to reuse it across multiple recipes.
