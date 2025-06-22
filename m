From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] masterpdfeditor: 5.9.86 -> 5.9.89
Date: Sun, 22 Jun 2025 23:12:14 +0000
Message-ID: <415143.rc2160521926@nixpkgs.nixlore.dev>
In-Reply-To: <415143.patch.bb418688f22d@nixpkgs.nixlore.dev>
References: <415143@nixpkgs.nixlore.dev> <415143.patch.bb418688f22d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415143#discussion_r2160521926
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/masterpdfeditor/package.nix b/pkgs/by-name/ma/masterpdfeditor/package.nix
> @@ -33,40 +39,45 @@ stdenv.mkDerivation rec {
> [...]
> -    install -Dm644 -t $out/share/applications masterpdfeditor5.desktop
> -    install -Dm755 -t $p                      masterpdfeditor5
> -    install -Dm644 license_en.txt $out/share/$name/LICENSE
> -    ln -s $p/masterpdfeditor5 $out/bin/masterpdfeditor5
> -    cp -v -r stamps templates lang fonts $p
> +    substituteInPlace usr/share/applications/net.code-industry.masterpdfeditor5.desktop \
> +      --replace-fail "Exec=/opt/master-pdf-editor-5/masterpdfeditor5" "Exec=masterpdfeditor5" \
> +      --replace-fail "Path=/opt/master-pdf-editor-5" "Path=$out/bin" \

What is the `Path` needed for? Assets or access to the binary entrypoint? If the former then perhaps:

```suggestion
      --replace-fail "Path=/opt/master-pdf-editor-5" "Path=$out/share/masterpdfeditor" \
```
