From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkdevicechooser: init at 1.1
Date: Sun, 04 Aug 2024 14:35:46 +0000
Message-ID: <332235.rc1703233510@nixpkgs.nixlore.dev>
In-Reply-To: <332235.patch.94a555610950@nixpkgs.nixlore.dev>
References: <332235@nixpkgs.nixlore.dev> <332235.patch.94a555610950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332235#discussion_r1703233510
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkdevicechooser/package.nix b/pkgs/by-name/vk/vkdevicechooser/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  preFixup = ''
> +    for f in "$out"/share/vulkan/explicit_layer.d/*.json "$out"/share/vulkan/implicit_layer.d/*.json; do
> +      jq <"$f" >tmp.json ".layer.library_path = \"$out/lib/\" + .layer.library_path"
> +      mv tmp.json "$f"
> +    done
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
