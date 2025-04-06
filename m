From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.langgraph*: fix `updateScript`, upgrade to latest
Date: Sun, 06 Apr 2025 23:38:45 +0000
Message-ID: <396103.rc2030305487@nixpkgs.nixlore.dev>
In-Reply-To: <396103.rc2029990054@nixpkgs.nixlore.dev>
References: <396103@nixpkgs.nixlore.dev> <396103.rc2029990054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396103#discussion_r2030305487
X-GitHub-Login: NickCao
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

I think there's no harm in exposing it either. It IS an actual pypi package, and does not have to be in lock step with langgraph. If having it as a separate package makes auto update easier, I'm all for it.
