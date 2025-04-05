From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.langgraph*: fix `updateScript`, upgrade to latest
Date: Sat, 05 Apr 2025 23:16:38 +0000
Message-ID: <396103.rc2029991113@nixpkgs.nixlore.dev>
In-Reply-To: <396103.rc2029990054@nixpkgs.nixlore.dev>
References: <396103@nixpkgs.nixlore.dev> <396103.rc2029990054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396103#discussion_r2029991113
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-prebuilt/default.nix b/pkgs/development/python-modules/langgraph-prebuilt/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  pytest-mock,
> +  pytestCheckHook,
> +
> +  # passthru
> +  nix-update-script,
> +}:
> +# langgraph-prebuilt isn't meant to be a standalone package but is bundled into langgraph at build time.
> +# It exists so the langgraph team can iterate on it without having to rebuild langgraph.

I could go back to having this be a subpackage inside the langgraph derivation. I pulled it out for two reasons:
1. -prebuilt's lifecycle is independent from langgraph, and
2. I ran into a blocker in trying to get auto-update working (the update tools aren't handing subpackages properly)

I don't have a strong bias for one approach over the other.
