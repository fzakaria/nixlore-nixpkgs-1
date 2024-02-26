From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.6.2 for x86_64-darwin
Date: Mon, 26 Feb 2024 03:12:47 +0000
Message-ID: <289999.rc1501999918@nixpkgs.nixlore.dev>
In-Reply-To: <289999.patch.a5c2fa9641a0@nixpkgs.nixlore.dev>
References: <289999@nixpkgs.nixlore.dev> <289999.patch.a5c2fa9641a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289999#discussion_r1501999918
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -1,149 +1,253 @@
> [...]
> +    # Place the binary and those dirs in libexec.
> +    install -m 755 -d "$out/libexec"
> +    install -m 644 -t "$out/libexec" icudt44l.dat
> +    install -m 755 -t "$out/libexec" "${ovftoolSystem.binName}"
> +
> +    # Rename to ovftool on install for all systems to ovftool
> +    if [ ! -f "$out/libexec/ovftool" ]; then
> +      mv "$out/libexec/${ovftoolSystem.binName}" "$out/libexec/ovftool"

Instead of needing `binName`, why not just normalize the ovftool binary path at the beginning of installPhase [edit: better would be a postUnpack]

```
if [ -f ovftool.bin ] && [ ! -f ovftool ]; then
    mv ovftool.bin ovftool
fi
```
