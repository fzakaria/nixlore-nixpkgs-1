From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.langgraph*: fix `updateScript`, upgrade to latest
Date: Sun, 06 Apr 2025 19:22:36 +0000
Message-ID: <396103.rc2030237809@nixpkgs.nixlore.dev>
In-Reply-To: <396103.rc2029990054@nixpkgs.nixlore.dev>
References: <396103@nixpkgs.nixlore.dev> <396103.rc2029990054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396103#discussion_r2030237809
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

> Also, in what situation would someone change this package without rebuilding the only thing (langgraph) justifying its existence?

The langgraph team split this code out so they could develop it on its own release cycle independent of the main package. (Supposedly this lets them move faster.)
