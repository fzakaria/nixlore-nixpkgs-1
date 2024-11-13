From: "andreaippo" <andreaippo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM crashes to tty after quick login
Date: Wed, 13 Nov 2024 16:23:01 +0000
Message-ID: <292980.c2474100431@nixpkgs.nixlore.dev>
In-Reply-To: <292980@nixpkgs.nixlore.dev>
References: <292980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292980#issuecomment-2474100431
X-GitHub-Login: andreaippo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like I celebrated too early.
> 
> WIth lightDM the login might be fast, but there is some issue still, at this point I suspect not specific to the DM.
> 
> Some flatpak apps I tried to launch won't start anymore, e.g.
> 
> ```
> ❯ /usr/bin/flatpak run --branch=stable --arch=x86_64 --command=Postman --file-forwarding com.getpostman.Postman @@u %U @@
> [8:1020/114551.880847:ERROR:bus.cc(407)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
> The disableGPU setting is set to undefined
> Not disabling GPU
> [8:1020/114552.093786:ERROR:ozone_platform_x11.cc(240)] Missing X server or $DISPLAY
> [8:1020/114552.093797:ERROR:env.cc(257)] The platform failed to initialize.  Exiting.
> [1020/114552.101884:ERROR:scoped_ptrace_attach.cc(27)] ptrace: Operation not permitted (1)
> ```
> 
> IIRC I was getting similar errors also from the rare successful SDDM logins, when I typed my password quickly.
> 
> Seems like the display server isn't being initialized properly at times.

It was my bad, I was starting X11 sessions from lightDM and hadn't noticed. My flatpaks were configured to expect a Wayland session instead.

So after switching the default session type to Wayland, problem solved. I have been using lightDM since then and my logins are blazing fast again with no adverse effects.

Just wanted to rectify my previous comment - doesn't help much with the SDDM issue, though. Well it confirms it's an SDDM-only issue.
