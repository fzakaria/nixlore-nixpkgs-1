From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rizin: 0.6.3 -> 0.7.2, cutter: 2.3.4 -> 2.3.4
Date: Wed, 06 Mar 2024 20:44:52 +0000
Message-ID: <293264.rc1515132712@nixpkgs.nixlore.dev>
In-Reply-To: <293264.patch.6b2e55e2bbfb@nixpkgs.nixlore.dev>
References: <293264@nixpkgs.nixlore.dev> <293264.patch.6b2e55e2bbfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293264#discussion_r1515132712
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/default.nix b/pkgs/development/tools/analysis/rizin/default.nix
> @@ -26,11 +25,11 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://github.com/rizinorg/rizin/releases/download/v${version}/rizin-src-v${version}.tar.xz";
> -    hash = "sha256-lfZMarnm2qnp+lY0OY649s206/LoFNouTLlp0x9FCcI=";
> +    hash = "sha256-FJ3I7tQHAIm25OZQcdVfVxwNLkxy0u5CBWKiMhMIwpQ=";
>    };
>  
>    mesonFlags = [

```suggestion
  mesonFlags = [
    "-Duse_sys_libzstd=enabled"
    "-Duse_sys_pcre2=enabled"
```

(except please put `use_sys_libzstd` after `use_sys_lz4` and `use_sys_pcre2` after `use_sys_tree_sitter`, the way it's ordered in meson_options.txt, I can't do it with Github suggestions)
