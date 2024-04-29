From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clatd: add module and test
Date: Mon, 29 Apr 2024 21:42:11 +0000
Message-ID: <305844.c2083732770@nixpkgs.nixlore.dev>
In-Reply-To: <305844@nixpkgs.nixlore.dev>
References: <305844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305844#issuecomment-2083732770
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've been trying this out. It generally works, but I get an error when my machine starts up:
> > ...
> > Everything works fine after manually restarting the service. This machine has a straightforward SLAAC setup with NetworkManager.
> 
> Is this due to the route not being available immediately on startup, but by the time you restart the service, the route now exists? The project recommends [here](https://github.com/toreanderson/clatd?tab=readme-ov-file#invocation) that clatd does not recognize changes in network connectivity and should be restarted by some external process. I've been using networkd-dispatcher for this, but it appears NetworkManager also has ways to hook into changes in connectivity.

I've put the script https://github.com/toreanderson/clatd/blob/master/scripts/clatd.networkmanager into `networking.networkmanager.dispatcherScripts` and it reliably restarts clatd when network changes.
