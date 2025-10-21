From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Tue, 21 Oct 2025 17:35:13 +0000
Message-ID: <404233.rc2449162472@nixpkgs.nixlore.dev>
In-Reply-To: <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2449162472
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -145,4 +148,186 @@ rec {
> [...]
> +    ]
> +    ```
> +
> +    :::
> +  */
> +  toCommandLineGNU =
> +    {
> +      isLong ? optionName: lib.stringLength optionName > 1,

Considering the

https://github.com/NixOS/nixpkgs/blob/d5b2808e77daf72a5970b320c6decb384d5f8dfc/lib/cli.nix#L299-L300

assertion, should we assume non-empty keys for the following possible simplification:

```suggestion
      isLong ? optionName: lib.stringLength optionName != 1,
```

This is probably fragile and not worth it. But worth pointing out.
