From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.mozc: 2.26.4660.102 -> 2.29.5268.102
Date: Mon, 29 Jan 2024 19:30:40 +0000
Message-ID: <282148.rc1470100264@nixpkgs.nixlore.dev>
In-Reply-To: <282148.rc1469247545@nixpkgs.nixlore.dev>
References: <282148@nixpkgs.nixlore.dev> <282148.rc1469247545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282148#discussion_r1470100264
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix
> @@ -1,89 +1,73 @@
> [...]
> -  configurePhase = ''
> -    runHook preConfigure
> +  inherit bazel;
>  
> -    export GYP_DEFINES="document_dir=$out/share/doc/mozc use_libzinnia=1 use_libprotobuf=1 ibus_mozc_path=$out/lib/ibus-mozc/ibus-engine-mozc zinnia_model_file=${tegaki-zinnia-japanese}/share/tegaki/models/zinnia/handwriting-ja.model"
> -    cd src && python build_mozc.py gyp --gypdir=${python3Packages.gyp}/bin --server_dir=$out/lib/mozc
> +  fetchAttrs = {
> +    sha256 = "sha256-17QHh1MJUu8OK/T+WSpLXEx83DmRORLN7yLzILqP7vw=";

Because the result is in a tar.gz it seems like it's not referencing anything.

```shell
# this only shows one reference
$ nix path-info ".#ibus-engines.mozc.deps" -r
/nix/store/p75bdk45s2ncjfqskhh8xwp47103hz49-ibus-mozc-2.29.5268.102-deps.tar.gz
```

Adding allowedReferences to fetchAttrs didn't seem to help in this case. Is there any simple way to check for references in maybe postInstal?
