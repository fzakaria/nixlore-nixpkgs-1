From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox-guest-modules-mainline: init
Date: Tue, 01 Jul 2025 21:25:14 +0000
Message-ID: <421602.c3025584149@nixpkgs.nixlore.dev>
In-Reply-To: <421602@nixpkgs.nixlore.dev>
References: <421602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421602#issuecomment-3025584149
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm afraid I don't understand the end goal here. Like, how does this solve the problem of conflicting by adding a dedicated package?

The 3rd party modules have a dedicated package. The mainline Virtualbox guest modules are not enabled in the NixOS kernel config for whatever reason. I think it's because of their names are conflicting and that creates a mess. However, this way, by providing packages for both, it's up to the user which modules they want to use.

So I would like to allow Virtualbox users using the upstream modules, but enabling by default is not an option at this point since it will cause problems for people using the 3rd party ones, or vice versa. The end goal would be modifying related NixOS config options allowing to choose the package with desired kernel modules. The upstream modules work fine with the Virtualbox services.

The in-tree modules are disabled here https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/common-config.nix#L951
