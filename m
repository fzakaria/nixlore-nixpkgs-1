From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Wed, 21 Aug 2024 01:26:31 +0000
Message-ID: <336137.rc1724163610@nixpkgs.nixlore.dev>
In-Reply-To: <336137.r2248937670@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.r2248937670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1724163610
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -797,7 +900,12 @@ def update_plugins(editor: Editor, args):
> [...]
>  
>      fetch_config = FetchConfig(args.proc, args.github_token)
> -    update = editor.get_update(args.input_file, args.outfile, fetch_config)
> +    update = editor.get_update(
> +        args.input_file,
> +        args.outfile,
> +        fetch_config,
> +        getattr(args, "update_only", None),  # if script was called without arguments

I recommend using names for the parameters here.
```suggestion
        input_file=args.input_file,
        output_file=args.outfile,
        config=fetch_config,
        to_update=getattr(args, "update_only", None),  # if script was called without arguments
```
