From: "labi-le" <labi-le@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains GoLand: Delve Debugger Segfaults
Date: Sat, 17 Aug 2024 10:36:37 +0000
Message-ID: <331479.c2294821832@nixpkgs.nixlore.dev>
In-Reply-To: <331479@nixpkgs.nixlore.dev>
References: <331479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331479#issuecomment-2294821832
X-GitHub-Login: labi-le
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this solution worked for me:
```nix
{ pkgs, ... }:

let
  golandCustomDelve = pkgs.jetbrains.goland.overrideAttrs (oldAttrs: {
    postFixup = (oldAttrs.postFixup or "") + ''
      rm -f $out/goland/plugins/go-plugin/lib/dlv/linux/dlv
      ln -s ${pkgs.delve}/bin/dlv $out/goland/plugins/go-plugin/lib/dlv/linux/dlv
    '';

  });
in
{
# ...
}
```
