From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce-plugins: init
Date: Wed, 06 Nov 2024 11:42:19 +0000
Message-ID: <336097.rc1830877337@nixpkgs.nixlore.dev>
In-Reply-To: <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
References: <336097@nixpkgs.nixlore.dev> <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336097#discussion_r1830877337
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/_maintainers/plugins_update.nu b/pkgs/applications/editors/lapce/_maintainers/plugins_update.nu
> @@ -0,0 +1,137 @@
> [...]
> +let plugins_dir = "plugins"
> +let index_path = $"($plugins_dir)/.#index.json"
> +
> +mkdir $plugins_dir
> +
> +if not ($index_path | path exists) {
> +    mut plugins = []
> +    mut offset = 0

Instead of using a loop and mutable state you can grab the plugins using the `generate` function

```
generate {|offset=0|
    let limit = 50
    let plugins = (http get $"https://plugins.lapce.dev/api/v1/plugins?offset=($offset)&limit=($limit)").plugins

    if ($plugins|is-not-empty) {
        {
            out: $plugins
            next: ($offset + ($plugins|length))
        }
    }
}
| flatten
```
