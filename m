From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: 0.75.2 -> 0.80.0
Date: Mon, 31 Mar 2025 03:17:38 +0000
Message-ID: <394651.rc2020368538@nixpkgs.nixlore.dev>
In-Reply-To: <394651.rc2020205629@nixpkgs.nixlore.dev>
References: <394651@nixpkgs.nixlore.dev> <394651.rc2020205629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394651#discussion_r2020368538
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-c-sharp/default.nix b/pkgs/development/python-modules/tree-sitter-c-sharp/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  version = "0.23.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "tree-sitter";
> +    repo = "tree-sitter-c-sharp";
> +    rev = "v${version}";
> +    hash = "sha256-weH0nyLpvVK/OpgvOjTuJdH2Hm4a1wVshHmhUdFq3XA=";
> +  };

I tried to move the required variable into the `let ... in` block, so this was definitely a mistake on my part during the migration from `fetchCargoTarball`.

However, after we switched to `fetchCargoVendor`, the variable ended up being used again 😆
