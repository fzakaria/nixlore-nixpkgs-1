From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sabnzbd: Process failes with INVALIDARGUMENT error
Date: Sun, 22 Jun 2025 15:59:05 +0000
Message-ID: <419012.c2994291407@nixpkgs.nixlore.dev>
In-Reply-To: <419012@nixpkgs.nixlore.dev>
References: <419012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419012#issuecomment-2994291407
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the issue is due to the default configuration file created when initially enabling sabnzbd, which is mostly an empty config and doesn't even define the address and port for sabnzbd. When I replaced the config file that was created when an existing config then I was able to successfully start the service.

This does bring to question a few things, since the address and port that sabnzbd should listen on is not configured via nix, does `services.sabnzbd.openFirewall` provide any actual value? Without being able to define a port for sabnzbd how does it know what port it should open up?
