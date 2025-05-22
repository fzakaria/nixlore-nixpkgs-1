From: "kahlstrm" <kahlstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: microsoft-identity-broker: something went wrong [1001]
Date: Thu, 22 May 2025 16:34:46 +0000
Message-ID: <401875.c2901878495@nixpkgs.nixlore.dev>
In-Reply-To: <401875@nixpkgs.nixlore.dev>
References: <401875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401875#issuecomment-2901878495
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue seems to be due to the way `microsoft-identity-broker` is packaged currently. It uses JavaFX 17 with WebKit support, while the original Ubuntu package seems to want Java 11 with WebKit support. JavaFX 11 was removed from Nixpkgs in #347149. What I've done to get beyond this is an overlay of [`microsoft-identity-broker`](https://github.com/kahlstrm/nixos-config/blob/main/pkgs/microsoft-identity-broker.nix) that uses an overlayed JDK with [`openjfx11`](https://github.com/kahlstrm/nixos-config/blob/main/pkgs/openjfx11/default.nix) with `WebKit` enabled. With these overlays I get beyond this error but am now stuck in pressing `Register`-button and it getting stuck in loading there.
