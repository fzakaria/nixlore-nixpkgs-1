From: "kimat" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: fix espanso options
Date: Thu, 06 Jun 2024 11:55:31 +0000
Message-ID: <316519.c2152211677@nixpkgs.nixlore.dev>
In-Reply-To: <316519@nixpkgs.nixlore.dev>
References: <316519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316519#issuecomment-2152211677
X-GitHub-Login: kimat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

This fixes the current error:

```
       error: attribute 'wayland' missing

       at /nix/store/axfhzzkixwwdmxlrma7k8f65214acvml-source/nixos/modules/services/desktops/espanso.nix:18:37:

           17|   config = mkIf cfg.enable {
           18|     services.espanso.package = mkIf cfg.wayland pkgs.espanso-wayland;
             |                                     ^
           19|     systemd.user.services.espanso = {
```
