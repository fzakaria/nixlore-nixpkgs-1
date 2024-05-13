From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.smartir: replace `disutils` with `packaging`
Date: Mon, 13 May 2024 15:03:32 +0000
Message-ID: <311375.rc1598632241@nixpkgs.nixlore.dev>
In-Reply-To: <311375.rc1598535926@nixpkgs.nixlore.dev>
References: <311375@nixpkgs.nixlore.dev> <311375.rc1598535926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311375#discussion_r1598632241
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/smartir/default.nix b/pkgs/servers/home-assistant/custom-components/smartir/default.nix
> @@ -17,17 +21,24 @@ buildHomeAssistantComponent rec {
>      hash = "sha256-E6TM761cuaeQzlbjA+oZ+wt5HTJAfkF2J3i4P1Wbuic=";
>    };
>  
> +  postPatch = lib.optionalString (pythonAtLeast "3.12") ''
> +    substituteInPlace custom_components/smartir/__init__.py \
> +      --replace-fail "distutils" "setuptools._distutils"
> +  '';

https://github.com/smartHomeHub/SmartIR/pull/1250, I'll update this PR with `fetchpatch`.
