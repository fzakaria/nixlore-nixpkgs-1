From: "Logan-A" <Logan-A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: 2.2.13 -> 2.2.15
Date: Fri, 31 Jan 2025 23:00:53 +0000
Message-ID: <378330.c2628537635@nixpkgs.nixlore.dev>
In-Reply-To: <378330@nixpkgs.nixlore.dev>
References: <378330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378330#issuecomment-2628537635
X-GitHub-Login: Logan-A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Marking as draft since multiplayer seems to be broken.
> 
> ```rust
> Binding to 0.0.0.0
> Network system buffer: 208Kb
> Binding to [::]
> Network system buffer: 208Kb
> 
> I_Error(): SOCK_Send, error sending to node 127 (No address) #1: Operation not permitted
> HMS: connecting 'https://ds.ms.srb2.org/MS/0/versions/18'...
> I_ShutdownGraphics(): shut down
> Shutting down joy system
> I_Joystick: SDL's Joystick system has been shutdown
> I_ShutdownTcpDriver: shut down
> double free or corruption (out)
> ```
> 
> CC: @olifloof

I think the masterserver lookup code is failing on systems with that don't have IPv6 setup when it try to access the masterserver URL via it's dual stack IPV4/IPv6 dns record.
try applying this patch from this upcoming MR at https://git.do.srb2.org/STJr/SRB2/-/merge_requests/2617 to our source code 
that should fix the issue

or patch the default value for `masterserver` from `https://ds.ms.srb2.org/MS/0` to `https://ipv4.ms.srb2.org/MS/0`
on line 66 of src/netcode/mserv.c
https://git.do.srb2.org/STJr/SRB2/-/blob/SRB2_release_2.2.15/src/netcode/mserv.c#L66


you could also try manually change the url used for masterserver lookups in a running copy of srb2 by pressing the tilde key, to open the console, then entering `masterserver https://ipv4.ms.srb2.org/MS/0`
