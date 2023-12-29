From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: 0.12.3 -> 0.13.0
Date: Fri, 29 Dec 2023 15:19:05 +0000
Message-ID: <277316.rc1438299844@nixpkgs.nixlore.dev>
In-Reply-To: <277316.patch.e524f32b7964@nixpkgs.nixlore.dev>
References: <277316@nixpkgs.nixlore.dev> <277316.patch.e524f32b7964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277316#discussion_r1438299844
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/alacritty/default.nix b/pkgs/applications/terminal-emulators/alacritty/default.nix
> @@ -107,16 +108,17 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    gzip -c extra/alacritty-msg.man > "$out/share/man/man1/alacritty-msg.1.gz"
> +    install -dm 755 "$out/share/man/man5"
> 
> -    install -Dm 644 alacritty.yml $out/share/doc/alacritty.yml
> +    scdoc < extra/man/alacritty.1.scd | gzip -c > $out/share/man/man1/alacritty.1.gz
> +    scdoc < extra/man/alacritty-msg.1.scd | gzip -c > $out/share/man/man1/alacritty-msg.1.gz
> +    scdoc < extra/man/alacritty.5.scd | gzip -c > $out/share/man/man5/alacritty.5.gz
> +    scdoc < extra/man/alacritty-bindings.5.scd | gzip -c > $out/share/man/man5/alacritty-bindings.5.gz

maybe refactor the whole block into
```sh
    for file in extra/man/*.scd; do
      name="$(basename $file .scd)"
      scdoc < $file | gzip -c > $out/share/man/man''${name##*.}/''${name}.gz
    done
```
It's not fewer lines, but it's more obvious (at least to me) that only the filename is changing, plus it will automatically pick up manpages added in future versions (if any).
Ideally, we'd just go `make install-man MANPATH=$out/share/man` but that's not in upstream's `Makefile`... yet?
