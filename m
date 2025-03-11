From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Tue, 11 Mar 2025 00:02:05 +0000
Message-ID: <387642.c2712115752@nixpkgs.nixlore.dev>
In-Reply-To: <387642@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#issuecomment-2712115752
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be best to keep the current variant.

Why? Your new changes change the paths the NixOS service uses for no reason, making packages added to environment.systemPackages be picked up as dovecot modules, and dovecot modules added via the service option be in /sw. Whatever implications that may have. All I wanted was for you to keep the dovecot module paths in $out/lib.

This essentially also makes the services.dovecot2.modules option redundant since all it does is add to environment.systemPackages.

In general I don't really see a problem with changing the location the NixOS service picks up modules though, that's how e.g. Qt plugins work too. I just think there's not enough of a reason to change it, and there's absolutely no reason to do it here. If you want to do it regardless, just do it in a separate PR, and also deprecate the modules option in that PR. And you'll probably need to set environment.pathsToLink as well.

> The $out/lib/dovecot directory contains the main dovecot libraries.

Okay, then keep them in $out/lib/dovecot/modules. Seems fine to me.
