From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: firefox-{devedition, beta}-unwrapped
Date: Fri, 07 Mar 2025 15:16:39 +0000
Message-ID: <387606.c2706713093@nixpkgs.nixlore.dev>
In-Reply-To: <387606@nixpkgs.nixlore.dev>
References: <387606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387606#issuecomment-2706713093
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May I ask though, why does it try to build firefox? I have chosen the firefox-beta module, not the unwrapped version.

`firefox-beta` is  wrapper around the `unwrapped` derivation. So the `unwrapped` dependency failing to build blocks the beta package that depends on it. The wrapper is used to provide everything needed for an expected experience with the application, including graphical/sounds/etc dependencies and allowing customization.
