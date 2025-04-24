From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: passthru postExtract option to wrapType2
Date: Thu, 24 Apr 2025 21:54:11 +0000
Message-ID: <399356.c2828950887@nixpkgs.nixlore.dev>
In-Reply-To: <399356@nixpkgs.nixlore.dev>
References: <399356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399356#issuecomment-2828950887
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alright, in that case I don't get why you would use `extractType2` and `wrapType2` in the same derivation. Unless I'm misunderstanding the builder, you get the extracted content in the working directory, and therefore don't need to reference the extracted content explicitly.

`wrapType2` has [machinery](https://github.com/NixOS/nixpkgs/blob/035127237485dc34bdfa852ac0d27769b4ac0981/pkgs/build-support/appimage/default.nix#L105-L112) needed for `nix-update`, which `beeper` uses.

I agree that it is odd to also have `extractType2`, but currently I'm unaware of a way to run this without a duplicate `extract`:

```nix
install -Dm 644 ${appimageContents}/beepertexts.png $out/share/icons/hicolor/512x512/apps/beepertexts.png
install -Dm 644 ${appimageContents}/beepertexts.desktop -t $out/share/applications/
```

Is there a good way to reference the contents inside `wrapType2`?
