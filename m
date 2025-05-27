From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] llm: re-add `withPlugins`, add many plugins, 0.25 -> 0.26
Date: Tue, 27 May 2025 17:10:08 +0000
Message-ID: <411459.rc2109737909@nixpkgs.nixlore.dev>
In-Reply-To: <411459.rc2109701791@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev> <411459.rc2109701791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459#discussion_r2109737909
X-GitHub-Login: philiptaron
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

Due to the `...` at the end, it actually is an open set. Putting anything in `python3Packages` (say, `boto3` 🤷🏻) works!

```
llm.withPlugins {
   boto3 = true;
}
```

The parameters are there to serve as documentation about what is and isn't a known LLM plugin.

We can do this a bunch of ways; this way struck me as the simplest and easiest, since it doesn't involve having Nix functions and pulling from a Nix function set.
