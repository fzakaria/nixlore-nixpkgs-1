From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: init at init at 9-1
Date: Thu, 14 Mar 2024 07:03:15 +0000
Message-ID: <295785.rc1524331000@nixpkgs.nixlore.dev>
In-Reply-To: <295785.rc1524227440@nixpkgs.nixlore.dev>
References: <295785@nixpkgs.nixlore.dev> <295785.rc1524227440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295785#discussion_r1524331000
X-GitHub-Login: NotAShelf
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

If you can agree on a structure, I'll proceed with it. I'm mostly indifferent to what we go with, however, I'd like to avoid dumping everything to $out if possible.

`$out/bin` and `$out/opt` (the current structure) mostly follow FHS (both /bin and /opt are used in FHS environments), but we can consider putting everything into /share as proton-ge has no binary (and by your logic, no /bin).
