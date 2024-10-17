From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.blink-cmp: init at 0.3.1
Date: Thu, 17 Oct 2024 10:48:27 +0000
Message-ID: <348105.rc1804544871@nixpkgs.nixlore.dev>
In-Reply-To: <348105.patch.79bb6a739116@nixpkgs.nixlore.dev>
References: <348105@nixpkgs.nixlore.dev> <348105.patch.79bb6a739116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348105#discussion_r1804544871
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix b/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    mkdir -p target/release
> +    ln -s ${blink-fuzzy-lib}/lib/libblink_cmp_fuzzy.${libExt} target/release/libblink_cmp_fuzzy.${libExt}
> +  '';
> +  meta = {
> +    description = "Performant, batteries-included completion plugin for Neovim ";
> +    homepage = "https://github.com/saghen/blink.cmp";
> +  };
> +  doInstallCheck = true;

We can also add a runtime test that checks whether `require("blink-cmp")` works in nvim lua.

```suggestion
  doInstallCheck = true;
  nvimRequireCheck = "blink-cmp";
```
