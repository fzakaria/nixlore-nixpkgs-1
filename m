From: "emhamm" <emhamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: remove hardcoded ntp servers
Date: Sun, 17 Mar 2024 15:47:49 +0000
Message-ID: <295927.c2002515169@nixpkgs.nixlore.dev>
In-Reply-To: <295927@nixpkgs.nixlore.dev>
References: <295927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295927#issuecomment-2002515169
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in plain english: 

there are defaults set in `options.networking.timeServers`, which may be overriden, but if deleted they reapear. 
This behaviour is not documented, it is just plain surprising and I call this a bug.

I tend to say the standard systemd-timesync config with their defaults does not apply here, because defaults are already set in nix options. What should be set is an empty meson array, because default ntp servers are configured in nixos config and not at compile time where it can not be changed with the options supposed to change this setting.
