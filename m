From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.xf86videovmware: fix 3d support with mesa
Date: Mon, 24 Mar 2025 07:05:05 +0000
Message-ID: <392492.c2747085254@nixpkgs.nixlore.dev>
In-Reply-To: <392492@nixpkgs.nixlore.dev>
References: <392492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392492#issuecomment-2747085254
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding the option makes it worse, actually, because now there's multiple configurations that need to be supported and tested. 

Alright. I dropped the commits again.

> I am going to try and get a VMWare install and see why auto-resize is not working with modesetting.

@K900 
As far as I can see it works like the following: 

Screen resize in host -> (RPC) -> vmtoolsd -> (syscall) kernel creates udev screen resize event -> xserver with xfx86-video-vmmware driver reads event -> (kernel mode setting) resizes guest window.

Now the question is why it does not work with the modesetting driver?
