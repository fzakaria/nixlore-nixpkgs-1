From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] llm: re-add `withPlugins`, add many plugins, 0.25 -> 0.26
Date: Tue, 27 May 2025 16:53:07 +0000
Message-ID: <411459.rc2109701791@nixpkgs.nixlore.dev>
In-Reply-To: <411459.patch.837cff79ca79@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev> <411459.patch.837cff79ca79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459#discussion_r2109701791
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
> @@ -22,6 +26,119 @@
> [...]
> +    llm.withPlugins { llm-gemini = true; llm-groq = true; }
> +    => «derivation /nix/store/<hash>-python3-3.12.10-llm-with-llm-gemini-llm-groq.drv»
> +    ```
> +
> +    :::
> +  */
> +  withPlugins =
> +    # Keep this list up to date with the plugins in python3Packages!

I'm unsure about this style vs just passing in a list of package references. Having an open set means you can add plugins that haven't been upstreamed to nixpkgs yet or override attrs of existing ones.
