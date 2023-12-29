From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: 0.12.3 -> 0.13.0
Date: Fri, 29 Dec 2023 15:59:11 +0000
Message-ID: <277316.rc1438316022@nixpkgs.nixlore.dev>
In-Reply-To: <277316.rc1438299844@nixpkgs.nixlore.dev>
References: <277316@nixpkgs.nixlore.dev> <277316.rc1438299844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277316#discussion_r1438316022
X-GitHub-Login: r-vdp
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

I think I prefer the current approach which doesn't use a bunch of cryptic bash-isms, especially since it's only 4 lines.
I think the best way forward to avoid this complexity, would be an upstream PR.
