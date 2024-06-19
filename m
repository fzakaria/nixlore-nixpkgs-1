From: "lcliu-gh" <lcliu-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockpit: add listenAddress and listenPort
Date: Wed, 19 Jun 2024 00:52:05 +0000
Message-ID: <320564.c2177318872@nixpkgs.nixlore.dev>
In-Reply-To: <320564@nixpkgs.nixlore.dev>
References: <320564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320564#issuecomment-2177318872
X-GitHub-Login: lcliu-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback.

> * Why not an option to set ListenStream directly? That could be set to `0.0.0.0:${cfg.port}`.

Mostly because I looked around at other modules and the convention seemed to be to have listenAddress and port/ listenPort be separate options.

Also I'm not quite sure what you mean by setting it to `0.0.0.0:${cfg.port}`, would you have an option called listenStream where you set the entire string (like listenStream = "127.0.0.1:9090") and then still keep the port option so you would have to set it twice? Or do you want to only have a listenStream option and then extrapolate port to a variable to be used elsewhere e.g in allowedTCPPorts? IMO keeping them separate seems the easiest/ most straightforward while still allowing the user more fine-grained control.

I saw the test beforehand and I wasn't aware this would change things, I'll have a look again tomorrow but yeah it doesn't seem like I would need to change much about it. Thanks again, I'll update this soon.
