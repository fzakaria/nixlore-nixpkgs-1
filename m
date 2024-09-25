From: "Flo2410" <Flo2410@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Wed, 25 Sep 2024 16:15:24 +0000
Message-ID: <339059.c2374533962@nixpkgs.nixlore.dev>
In-Reply-To: <339059@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#issuecomment-2374533962
X-GitHub-Login: Flo2410
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I had the same issue installing ente-auth.
> > I figured out that you have to install the xdg-user-dirs package to fix this issue.
> > Unforunatly I can't rember were I read this.
> 
> Upstream issue on arch: [ente-io/ente#2046](https://github.com/ente-io/ente/issues/2046) Going into a nix shell with `xdg-user-dirs` fixes this error, but then there's a new error: `** (ente_auth:42549): WARNING **: 17:51:53.995: libsecret_error: Failed to unlock the keyring [ERROR:flutter/runtime/dart_vm_initializer.cc(41)] Unhandled Exception: PlatformException(Lib secret error, Failed to unlock the keyring, null, null) ` On arch this is fixed by installing `gnome-keyring`, on NixOS going into a nix-shell with `gnome-keyring` doesn't fix it. A weird thing is putting `xdg-user-dirs` into `buildInputs` doesn't fix the first error.
> 
> I'll check what keyring related NixOS options are later, thanks everyone for the help!

Oh ya, that issue is where I found that fix.
I'm using the kde wallet and it works fine.
