From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: add patch for aiorpcx 0.24 compatibility
Date: Mon, 10 Feb 2025 15:53:26 +0000
Message-ID: <380708.rc1949383352@nixpkgs.nixlore.dev>
In-Reply-To: <380708.patch.e3d7bbab8b3b@nixpkgs.nixlore.dev>
References: <380708@nixpkgs.nixlore.dev> <380708.patch.e3d7bbab8b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380708#discussion_r1949383352
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -108,10 +119,7 @@ python3.pkgs.buildPythonApplication rec {
>  
>    postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
>      substituteInPlace $out/share/applications/electrum.desktop \
> -      --replace 'Exec=sh -c "PATH=\"\\$HOME/.local/bin:\\$PATH\"; electrum %u"' \
> -                "Exec=$out/bin/electrum %u" \
> -      --replace 'Exec=sh -c "PATH=\"\\$HOME/.local/bin:\\$PATH\"; electrum --testnet %u"' \
> -                "Exec=$out/bin/electrum --testnet %u"
> +      --replace-fail "Exec=electrum %u" "Exec=$out/bin/electrum %u"

let's also update testnet:

```suggestion
      --replace-fail "Exec=electrum %u" "Exec=$out/bin/electrum %u" \
      --replace-fail "Exec=electrum --testnet %u" "Exec=$out/bin/electrum --testnet %u" \
```
