From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lib: add option parameter for default value priority
Date: Sun, 03 Nov 2024 21:36:16 +0000
Message-ID: <296979.rc1827071627@nixpkgs.nixlore.dev>
In-Reply-To: <296979.patch.75ca5935f1fa@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev> <296979.patch.75ca5935f1fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979#discussion_r1827071627
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1023,12 +1025,32 @@ let
> [...]
> +  priorities = {
> +    # Priority of options' default values
> +    optionDefault = 1500;
> +    # Used in config sections of non-user modules to set a default.
> +    # (This is not the default priority assigned to values!)
> +    configDefault = 1000;
> +    # The priority that values get assigned by default around which other
> +    # priorities scale. This is the true "default" priority.

```suggestion
    # The priority that values get assigned by default around which other
    # priorities scale. This is the true "default" priority if you don't explicitly provide a priority in your config.
```
