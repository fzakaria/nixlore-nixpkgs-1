From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager doesn't start on boot
Date: Sat, 28 Dec 2024 09:41:21 +0000
Message-ID: <368262.c2564282313@nixpkgs.nixlore.dev>
In-Reply-To: <368262@nixpkgs.nixlore.dev>
References: <368262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368262#issuecomment-2564282313
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also wondering why the change in #365809 was only done for NetworkManager.
> dhcpcd for example is still wantedBy multi-user.target.

There's nothing specific to NetworkManager in that PR: it's just that multi-user.target no longer wants network-online.target (which was nonsense), and probably as a side effect was pulling in NetworkManager.service.

In fact, the upstream unit has `WantedBy=multi-user.target` in the install section, but this is ignored in NixOS and needs to be specified manually (see https://github.com/NixOS/nixpkgs/issues/81138). It looks like someone missed it.
