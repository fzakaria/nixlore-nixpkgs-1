From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] masterpdfeditor: 5.9.86 -> 5.9.89
Date: Mon, 23 Jun 2025 07:11:33 +0000
Message-ID: <415143.rc2160879871@nixpkgs.nixlore.dev>
In-Reply-To: <415143.patch.bb418688f22d@nixpkgs.nixlore.dev>
References: <415143@nixpkgs.nixlore.dev> <415143.patch.bb418688f22d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415143#discussion_r2160879871
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/masterpdfeditor/package.nix b/pkgs/by-name/ma/masterpdfeditor/package.nix
> @@ -36,40 +36,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --replace-fail "Exec=/opt/master-pdf-editor-5/masterpdfeditor5" "Exec=masterpdfeditor5" \
> +      --replace-fail "Path=/opt/master-pdf-editor-5" "Path=$out/share/masterpdfeditor" \
> +      --replace-fail "/opt/master-pdf-editor-5/masterpdfeditor5.png" "masterpdfeditor5"
> +    cp -r usr $out
> +    install -Dm755 masterpdfeditor5 -t $out/share/masterpdfeditor
> +    cp -r stamps templates lang fonts $out/share/masterpdfeditor
> +    mkdir $out/bin
> +    ln -s $out/share/masterpdfeditor/masterpdfeditor5 $out/bin/masterpdfeditor5

It's odd to have the binary in `$out/share` - why is that? Can it not be in `$out/bin` directly?
