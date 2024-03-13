From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] proton-ge-custom: init at 9-1
Date: Wed, 13 Mar 2024 15:55:12 +0000
Message-ID: <294532.rc1523528465@nixpkgs.nixlore.dev>
In-Reply-To: <294532@nixpkgs.nixlore.dev>
References: <294532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294532#discussion_r1523528465
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-custom/package.nix b/pkgs/by-name/pr/proton-ge-custom/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildCommand = ''
> +    runHook preBuild
> +    mkdir -p $out/{bin,opt}
> +    tar -C $out/opt --strip=1 -x -f $src
> +    ln -s $out/opt/toolmanifest.vdf $out/bin/toolmanifest.vdf
> +    install -Dm644 $out/opt/compatibilitytool.vdf $out/bin/compatibilitytool.vdf
> +    substituteInPlace $out/bin/compatibilitytool.vdf \
> +      --replace-fail "\"install_path\" \".\"" "\"install_path\" \"$out/opt\""

Nit: A bit clearer to read:

```suggestion
    substituteInPlace $out/bin/compatibilitytool.vdf \
      --replace-fail '"install_path" "."' '"install_path" "${placeholder "out"}/opt"'
```
