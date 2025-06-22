From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Sun, 22 Jun 2025 05:35:58 +0000
Message-ID: <406725.c2993950416@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2993950416
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > hmm I'm experiencing the same issue too. `curl ipinfo.io` works but `curl www.google.com` doesn't work. Looking into it
> 
> Are you sure it wasn't from just picking a server was either a poor IP address reputation or being geo/bot blocked?
> 
> Google and GitHub services seem to be working fine from Chicago, regardless of browser or CLI tool.
> 
> ```
> > nordvpn status
> Status: Connected
> Server: United States #8798
> Hostname: us8798.nordvpn.com
> IP: ...
> Country: United States
> City: Chicago
> Current technology: NORDLYNX
> Current protocol: UDP
> Post-quantum VPN: Disabled
> Transfer: 33.64 MiB received, 1.86 MiB sent
> Uptime: 6 minutes 18 seconds
> ```
> 
> Could've also been a resuduall network complication from Google's global scale outage from last week?

Turns out it works for me! I had to disconnect from the vpn on my HOST system (and disable killswitch). After that the connection on my VM worked as expected. This is new behavior for me because all my previous testing was performed in the VM while also connected to vpn on the HOST. Anyway, `curl www.google.com` is working and I'm able to navigate the internet while connected to vpn using either protocols. @dimkNevidimk could this resolves your issue?
