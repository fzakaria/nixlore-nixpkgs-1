From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Thu, 13 Jun 2024 09:27:14 +0000
Message-ID: <279789.c2165115220@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2165115220
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, apply at runtime workaround should probably be removed. I've tried it on KDE Plasma, it's likely overriding too late (or does not do hotplug). I see incorrect refresh rate in display settings, despite `display-edid-apply.service` finishing without errors. Correct values appear after manual `echo 1 > /sys/kernel/debug/dri/.../trigger_hotplug`

Yeah I've also observed it sometimes not working, seems like it needs to settle in before hotplug works depending on the display manager/something else.
