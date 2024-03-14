From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: init at init at 9-1
Date: Thu, 14 Mar 2024 13:01:40 +0000
Message-ID: <295785.rc1524827962@nixpkgs.nixlore.dev>
In-Reply-To: <295785.rc1524227440@nixpkgs.nixlore.dev>
References: <295785@nixpkgs.nixlore.dev> <295785.rc1524227440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295785#discussion_r1524827962
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildCommand = ''
> +    runHook preBuild
> +    mkdir -p $out/{bin,opt}
> +    tar -C $out/opt --strip=1 -x -f $src
> +    ln -s $out/opt/toolmanifest.vdf $out/bin/toolmanifest.vdf
> +    install -Dm644 $out/opt/compatibilitytool.vdf $out/bin/compatibilitytool.vdf
> +    substituteInPlace $out/bin/compatibilitytool.vdf \
> +      --replace-fail '"install_path" "."' '"install_path" "${placeholder "out"}/opt"'

This would simplify packaging a lot (bin packages could basically just be unpacked into the output; no patching required) and provide a sane standard that can be checked for at eval time.

Only code that explicitly looks for the `compatibilitytools` output (like the extraCompatTools NixOS option would) would be able to discover these files and it'd then obviously be their responsibility to handle them appropriately.

When a user would accidentally install `proton-ge-bin`, into some env, the `out` (or `bin`) outputs are used. If we were to put the compatibility tool files into a separate output that isn't either of those, including the package inside an env would be a no-op; no global paths littered with files.
