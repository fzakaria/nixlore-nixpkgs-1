From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrypted: init at 0.139.0
Date: Sun, 10 Aug 2025 21:04:29 +0000
Message-ID: <404971.c3172890448@nixpkgs.nixlore.dev>
In-Reply-To: <404971@nixpkgs.nixlore.dev>
References: <404971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404971#issuecomment-3172890448
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which is only compatible with Python 3.9. How was this solved in your solution

That's just incompatible with current nixpkgs policy. Python 3.9 is [EOL](https://endoflife.date/python), so support for it is not available since NixOS release 22.11. Also I don't think coral and google have been maintaining the underlying dependencies for the plugin either, so it's bitrotted a lot...

Also, the "full docker file" isn't something I'm trying to replicate here. I'm not building a framework for setting up a package, that's a NixOS modules' job. A plain _package_ just needs to function, and it does... yes not with the tflite plugin, but there's not a lot I can do there...

> `SCRYPTED_CAN_RESTART`, `SCRYPTED_VOLUME`, and `SCRYPTED_INSTALL_PATH`

I think that's generally up to the user, or a nixos module if desired... also those variables look like they are needed for docker environments because otherwise scrypted gets lost. When not run in a container it can just use the XDG standard (`~/.local/share` or `/var/lib` for root) to store it's state...
