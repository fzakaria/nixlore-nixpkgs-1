From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JavaFX can not find glassgtk3
Date: Tue, 29 Oct 2024 23:06:56 +0000
Message-ID: <338165.c2445484432@nixpkgs.nixlore.dev>
In-Reply-To: <338165@nixpkgs.nixlore.dev>
References: <338165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338165#issuecomment-2445484432
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`javaPackages.openjfx11` is not even a package anymore, at least on current master, so I cannot begin to reproduce this. Furthermore, it seems what you wanted to do was use a `jdk` derivation with `.overrideAttrs { withJavaFX = true; }` instead of whatever you're currently doing.

I'm also not quite sure what you're trying to do. It seems you're trying to compile some software? It's usually expected that software fails to link without the appropriate environment setup, either in a devshell or via a derivation. I'm not particularly sure where JavaFX played a part in causing things to fail.
