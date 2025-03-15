From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/flashprog: Enable depending NixOS modules
Date: Sat, 15 Mar 2025 22:11:23 +0000
Message-ID: <389346.c2727023593@nixpkgs.nixlore.dev>
In-Reply-To: <389346@nixpkgs.nixlore.dev>
References: <389346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389346#issuecomment-2727023593
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are these modules necessary for operation?

flashprog uses the libraries libjaylink and libftdi as you can see. So in order to use the hardware without being root it's needed to enable the udev rules, which is what I think an user expects when they enable the flashprog module.

> And I'm also not sure if it's a good idea to always remove these udev rules

Why is that? Please state a reason. These few rules within flashprog are duplicate with the ones from libftdi and if not removed they essentially conflict with them. flashprog uses libftdi anyways. So what's the problem here?
