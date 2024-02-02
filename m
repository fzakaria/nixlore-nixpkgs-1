From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 02 Feb 2024 03:01:12 +0000
Message-ID: <285660.rc1475463736@nixpkgs.nixlore.dev>
In-Reply-To: <285660.patch.c3c09a31e6fb@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.patch.c3c09a31e6fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1475463736
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xppen/package.nix b/pkgs/by-name/xp/xppen/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +          --replace "/usr/share/icons/hicolor/256x256/apps/xppentablet.png" "xppentablet"
> +  '';
> +
> +  meta = with lib; {
> +    description = "XPPen driver";
> +    homepage = "https://www.xp-pen.com/";
> +    downloadPage = "https://www.xp-pen.com/download/";
> +    license = licenses.unfreeRedistributable;

You mentioned being usure about the Licensing.
Looking into the the archive at `/App/usr/lib/doc/EULA` is an End-User License Agreement.
The relevant parts seem to these two:
```
1.License
This EULA grants you a non-exclusive, revocable, non-transferable, limited license to download, install and use the SOFTWARE after purchasing a Hanvon Ugee product from Hanvon Ugee or its subsidiaries and affiliates ,or through its authorized sales channels, you shall strictly abide by the terms of this EULA. 
2.Restrictions
Except for the limited license expressly granted in the "License" section of this EULA, you have no other rights to this SOFTWARE . More restrictions on your use of this SOFTWARE are as follows. You must not:
A. copy or use the SOFTWARE for any purpose other than as permitted under the above section  "License".
B. modify, make derivative works of, disassemble, decrypt, reverse compile or reverse engineer any part of the SOFTWARE.
C. remove, alter or obscure any proprietary notice (including any notice of copyright or trademark) of the author or its affiliates, partners of the SOFTWARE.
```
TLDR: You may `download, install and use the SOFTWARE`, but not redistribute.
-> Use `licenses.unfree` instead

Caveat: I am not a Lawyer and this isn't legal advise. :smile:
