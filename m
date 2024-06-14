From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ludusavi: install shell completions
Date: Fri, 14 Jun 2024 21:33:57 +0000
Message-ID: <299312.rc1640374234@nixpkgs.nixlore.dev>
In-Reply-To: <299312.patch.364a2779e9ff@nixpkgs.nixlore.dev>
References: <299312@nixpkgs.nixlore.dev> <299312.patch.364a2779e9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299312#discussion_r1640374234
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/ludusavi/default.nix b/pkgs/applications/backup/ludusavi/default.nix
> @@ -55,6 +57,11 @@ rustPlatform.buildRustPackage rec {
>      install -Dm644 "assets/${pname}.desktop" -t "$out/share/applications/"
>      install -Dm644 assets/MaterialIcons-Regular.ttf -t "$out/share/fonts/TTF/"
>      install -Dm644 LICENSE -t "$out/share/licenses/${pname}/"
> +

```suggestion
    '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
