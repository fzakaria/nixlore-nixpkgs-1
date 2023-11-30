From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensearch: link plugins from opensearch package
Date: Thu, 30 Nov 2023 18:48:19 +0000
Message-ID: <265193.rc1411129473@nixpkgs.nixlore.dev>
In-Reply-To: <265193.patch.aca76b750da3@nixpkgs.nixlore.dev>
References: <265193@nixpkgs.nixlore.dev> <265193.patch.aca76b750da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265193#discussion_r1411129473
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -186,6 +198,13 @@ in
>                shopt -s inherit_errexit
>  
>                # Install plugins
> +
> +              # remove plugins directory if it is empty.
> +              if [ -z "$(ls -A ${cfg.dataDir}/plugins)" ]; then
> +                rm -r "${cfg.dataDir}/plugins"

Does this fail for you on first run?
I'm finding that my data dir is empty, so the `ls` fails
Usually [`errexit`](https://github.com/0z13/nixpkgs/blob/aca76b750da32c533e0e93139f32455ff77f869d/nixos/modules/services/search/opensearch.nix#L197) would catch this and terminate the script, but because it's part of `if`, `errexit` doesn't catch it and it's treated as if `ls` returns an empty string
Then the `rm` tries to delete the nonexistent `plugins` dir, and fails, and is now caught by `errexit`
