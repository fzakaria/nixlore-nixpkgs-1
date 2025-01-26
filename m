From: "opsroller" <opsroller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications (gnome related possibly) don't work after update
Date: Sun, 26 Jan 2025 17:12:32 +0000
Message-ID: <353990.c2614511342@nixpkgs.nixlore.dev>
In-Reply-To: <353990@nixpkgs.nixlore.dev>
References: <353990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353990#issuecomment-2614511342
X-GitHub-Login: opsroller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AMD GPU same issue with `GDK_BACKEND=wayland`. `GDK_BACKEND=x11` works fine. Just checked on latest release.
> 
> `"GDK_DISABLE" = "gles-api";` made no effect, but `GSK_RENDERER=cairo` works with GDK_BACKEND=wayland.

I actually went on a debugging spree, to the depths of GTK3/GDK and the bugs are everywhere. The GStreamer stuff is all broken and needs some basic rewrites that offload via Vulkan instead of OpenGL to take advantage of newer hardware. So I gave up and switched out my media player app to VLC. I really wanted a GTK4 / libadwaita based player but oh well.
