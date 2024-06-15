From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Sat, 15 Jun 2024 16:12:02 +0000
Message-ID: <319865.c2170103251@nixpkgs.nixlore.dev>
In-Reply-To: <319865@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#issuecomment-2170103251
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not just VDPAU, VA-API driver is not loaded correctly without their appropriate environment [variable set](https://github.com/JohnRTitor/nix-conf/blob/53e09211ad9abc688abe3c15b2ddcd4c3cff24a0/system/hardware/graphics.nix#L67-L68).

There does not appear to be a `amdgpu` driver for VDPAU and VAAPI, but `radeonsi` just works fine. I wouldn't mind adding a suboption here, but the driver naming kinda puts me off. Thoughts @SuperSandro2000 @Mic92 @K900 ?
