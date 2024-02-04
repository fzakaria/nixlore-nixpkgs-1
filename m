From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: fix https firewall exception
Date: Sun, 04 Feb 2024 11:33:23 +0000
Message-ID: <285628.c1925716721@nixpkgs.nixlore.dev>
In-Reply-To: <285628@nixpkgs.nixlore.dev>
References: <285628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285628#issuecomment-1925716721
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I don't know how I missed that. Then it should definitely not a rename. The question now is - should the HTTPS port be exposed?
The problem I see with not exposing it is that it leads to a very confusing situation while setting up. It looks like after setting up the controller it just doesn't react. This led at least me to trying a bunch of different versions of the controller since I thought it was broken, until I realized that the port it was trying to redirect me to was missing. I would also argue that when someone elects to expose the controller through the firewall by explicitly setting `openFirewall`, they would expect the service to be exposed?

That said, I'm very new at nixos administration and this is my first contribution here, so I won't act like I know what I'm doing 😅
