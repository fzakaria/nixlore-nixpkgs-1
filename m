From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.80.0 -> 2.80.2
Date: Tue, 21 May 2024 05:19:41 +0000
Message-ID: <309952.c2121761446@nixpkgs.nixlore.dev>
In-Reply-To: <309952@nixpkgs.nixlore.dev>
References: <309952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309952#issuecomment-2121761446
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke [`libmodulemd` build](https://hydra.nixos.org/build/260224713), perhaps surprisingly:
```
meson.build:78: WARNING: glib >= 2.79.0 documention might not be properly referred from libmodulemd documentation.

meson.build:87:6: ERROR: Problem encountered: Missing GTK documentation for glib: /nix/store/la2ylr97skw8rigwx4bg691lni3hvx04-glib-2.80.2-devdoc/share/doc/glib-2.0/glib/index.html
```
/cc the staging-next PR #312133.  Some RPM-related packages depend on this.  (I checked locally that reverting this glib bump would fix the build.)
