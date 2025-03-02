From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Sun, 02 Mar 2025 14:59:53 +0000
Message-ID: <386368.rc1976647849@nixpkgs.nixlore.dev>
In-Reply-To: <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1976647849
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -0,0 +1,302 @@
> [...]
> +        config_file += generate_config_entry(profile, gen, spec)
> +
> +  config_file_path = os.path.join(limine_dir, 'limine.conf')
> +  config_file += '\n# NixOS boot entries end here\n\n'
> +
> +  for name, entry in config('extraEntries').items():
> +    indented_entry = textwrap.indent(entry, '  ')
> +    config_file += f'/{name}\n{indented_entry}\n'

I doubt this would work for directory entries with sub-entries. Consider generating entries from attrsets like how I do in [nixstrap](https://git.sr.ht/~asya/nixstrap/tree/master/item/modules/boot/entry.nix#L97) or taking an unparsed string to append to the config verbatim.
