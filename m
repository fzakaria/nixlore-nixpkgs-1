From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to build: iproute2-6.5.0/etc': No such file or directory
Date: Fri, 27 Oct 2023 16:23:10 +0000
Message-ID: <263445.c1783185941@nixpkgs.nixlore.dev>
In-Reply-To: <263445@nixpkgs.nixlore.dev>
References: <263445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263445#issuecomment-1783185941
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@naturallaw777 I think that the mullvad module [enables the iproute2 module](https://github.com/NixOS/nixpkgs/blob/df67798db1bd148f44efcb47ee3da094ba4f2fcc/nixos/modules/services/networking/mullvad-vpn.nix#L42), so is it perhaps that without mullvad, you're not requiring `iproute2` and so there's no problem? ie. if `iproute2` is broken for you, then `mullvad` makes that breakage obvious, but `mullvad` isn't necessarily the cause.
