From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Netdata: agent was built with --disable-cloud
Date: Sat, 30 Dec 2023 16:43:55 +0000
Message-ID: <277748.c1872562639@nixpkgs.nixlore.dev>
In-Reply-To: <277748@nixpkgs.nixlore.dev>
References: <277748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277748#issuecomment-1872562639
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not knowing much about netdata in particular, but did you try to override the arg `withCloud`. https://github.com/NixOS/nixpkgs/blob/cfc3698c31b1fb9cdcf10f36c9643460264d0ca8/pkgs/tools/system/netdata/default.nix#L11
It seems that the maintainer did not set it as default (which sounds reasonable for me, when opting for smaller derivation)
That should be used with the package option then, so `services.netdata.package = pkgs.netdata.override { withCloud = true; }`
(Written in the phone, so please double check 🙂 )
