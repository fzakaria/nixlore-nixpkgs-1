From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Tue, 20 Aug 2024 19:22:48 +0000
Message-ID: <336137.rc1723869163@nixpkgs.nixlore.dev>
In-Reply-To: <336137@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1723869163
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -772,7 +875,7 @@ def rewrite_input(
>          fieldnames = ["repo", "branch", "alias"]
>          writer = csv.DictWriter(f, fieldnames, dialect="unix", quoting=csv.QUOTE_NONE)
>          writer.writeheader()
> -        for plugin in sorted(plugins):
> +        for plugin in sorted(plugins, key=lambda x: x.name):

interesting fact: plugin's URI is not unique, but name is. It is because there can be multiple plugins in one repo but on different branches (e.g. different versions, see [harpoon](https://github.com/NixOS/nixpkgs/blob/9caabb561519db70906c1435a3842417f519f1d9/pkgs/applications/editors/vim/plugins/vim-plugin-names#L386-L387)) and name is used as a key in the final result
