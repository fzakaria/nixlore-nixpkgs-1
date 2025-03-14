From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.sleep_as_android: init at 2.3.2
Date: Fri, 14 Mar 2025 13:04:33 +0000
Message-ID: <389793.rc1995523306@nixpkgs.nixlore.dev>
In-Reply-To: <389793.rc1995477853@nixpkgs.nixlore.dev>
References: <389793@nixpkgs.nixlore.dev> <389793.rc1995477853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389793#discussion_r1995523306
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/sleep_as_android/package.nix b/pkgs/servers/home-assistant/custom-components/sleep_as_android/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    # Given that it's about git, we should be able to ignore it
> +    # pre-commit
> +  ];
> +
> +  pytestFlagsArray = [
> +    # Fixes `AttributeError: 'async_generator' object has no attribute 'data'`
> +    "--asyncio-mode=auto"
> +  ];

It seems it's pulled in by `pytest-homeassistant-custom-component`. There's an issue on the official repo (https://github.com/MatthewFlamm/pytest-homeassistant-custom-component/issues/158) which was closed without being fixed upstream it seems.

Added a comment referencing the issue.
