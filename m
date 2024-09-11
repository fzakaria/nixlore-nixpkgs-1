From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: packaging fixes
Date: Wed, 11 Sep 2024 19:38:23 +0000
Message-ID: <341161.rc1755477772@nixpkgs.nixlore.dev>
In-Reply-To: <341161.patch.5db909d42723@nixpkgs.nixlore.dev>
References: <341161@nixpkgs.nixlore.dev> <341161.patch.5db909d42723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341161#discussion_r1755477772
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -183,6 +183,14 @@ goBuild (
> [...]
>      '';
> +
> +    overrideModAttrs = (
> +      finalAttrs: prevAttrs: {
> +        # don't run llama.cpp build in the module fetch phase
> +        preBuild = "";
> +      }
> +    );

I had noticed that the module vendoring derivation was taking strangely long to build, and even that it was building c++ code, but had never realized what was happening. Thank you for the fix!
