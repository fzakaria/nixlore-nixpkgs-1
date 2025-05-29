From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 5.2.0 -> 6.0.5
Date: Thu, 29 May 2025 01:41:10 +0000
Message-ID: <411922.rc2113017515@nixpkgs.nixlore.dev>
In-Reply-To: <411922.patch.123eb00eada8@nixpkgs.nixlore.dev>
References: <411922@nixpkgs.nixlore.dev> <411922.patch.123eb00eada8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411922#discussion_r2113017515
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
> @@ -51,16 +51,20 @@ python3Packages.buildPythonApplication rec {
> [...]
>      pyicu
>      matplotlib
>      openai
> +    markitdown
>    ];
>  
> +  optional-dependencies = {
> +    speech-to-text = with python3Packages; [ openai-whisper ];

```suggestion
    speech-to-text = [ python3Packages.openai-whisper ];
```
