From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: Improve layer sharing for large images
Date: Sat, 06 Sep 2025 08:20:42 +0000
Message-ID: <355189.rc2326643227@nixpkgs.nixlore.dev>
In-Reply-To: <355189.patch.ff214e9d0e5e@nixpkgs.nixlore.dev>
References: <355189@nixpkgs.nixlore.dev> <355189.patch.ff214e9d0e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355189#discussion_r2326643227
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/auto-layer.py b/pkgs/build-support/docker/auto-layer.py
> @@ -0,0 +1,164 @@
> [...]
> +    if layer_count(new_layer_split) > layer_limit:
> +        break
> +    layer_split = new_layer_split
> +
> +def layer_info(layer_id):
> +    paths = {path
> +             for path, layer_id_2 in layer_split.items()
> +             if layer_id == layer_id_2}

This test doesn't make sense to me yet. Could you comment on what's going on in this set construction?
