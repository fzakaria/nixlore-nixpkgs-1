From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wooting-udev-rules: add rules for Wooting 80HE
Date: Thu, 31 Oct 2024 18:19:13 +0000
Message-ID: <344009.c2450545532@nixpkgs.nixlore.dev>
In-Reply-To: <344009@nixpkgs.nixlore.dev>
References: <344009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344009#issuecomment-2450545532
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@justinas 

> Would love input from maintainers or users of Wooting devices on whether we should switch to the official ruleset. Among another things, it should make maintenance easier, as we won't have to add every new device.

Regarding the uaccess approach, I think it would be good probably to switch to that.

As for explicit rules for each device, In the PR I made (which I referenced earlier), I decided to follow the style used here in nixpkgs rather than the one provided by wooting for a couple of reasons:

1. More explicit rules might be better in some corner cases where one needs to for some reason exclude some IDs, so might as well not throw away the extra information we have.

2. The Wooting vendor ID is not the same for the very early devices, so it's conceivable that it might change again at some point. In that case, it would probably be better to just keep the explicit rules.

However, I do think it might be a good idea to add one final catch-all rule with the current Wooting IDs to allow newer devices to work without users having to tinker too much.

I think I would still be in favor of adding the explicit rules for new devices when possible still too.
