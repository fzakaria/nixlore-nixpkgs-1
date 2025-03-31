From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: 0.75.2 -> 0.80.0
Date: Mon, 31 Mar 2025 03:44:56 +0000
Message-ID: <394651.rc2020379793@nixpkgs.nixlore.dev>
In-Reply-To: <394651.rc2020209567@nixpkgs.nixlore.dev>
References: <394651@nixpkgs.nixlore.dev> <394651.rc2020209567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394651#discussion_r2020379793
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
> @@ -9,11 +9,8 @@
> [...]
>  
>  let
> -  python3 = python312.override {
> -    self = python3;
> -    packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
> -  };
> -  version = "0.75.2";
> +  python3 = python312;

I'm not entirely sure whether it works with Python 3.13 or not, but I noticed that a related issue is still open and pinned upstream.

On the other hand, I personally prefer not to pin the Python version within Python packages. Instead, I suggest marking them as disabled when incompatible, and pinning the Python version in the application itself.
