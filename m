From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: init at 1.4.1
Date: Mon, 20 May 2024 13:03:42 +0000
Message-ID: <312900.c2120421519@nixpkgs.nixlore.dev>
In-Reply-To: <312900@nixpkgs.nixlore.dev>
References: <312900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312900#issuecomment-2120421519
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Done considering #291442. I opted against reusing the module, I think having a module which in the end adds one udev rule is not worth the extra file in the tree.
> 
> @sund3RRR Can you check this build on darwin? I see a chance that it might just work. @GrahamcOfBorg build imsprog

I don't know why NixOS can't enable udev rules from package without manually adding this in configuration. I think using it without a module is bad idea because new users may not understand why imsprog can't detect their programmer, because they don't know how to enable the rules.

I tested this thing on macOS and this doesn't work by imsprog design. This program needs additional feature to add macos device detection, so I set meta.platforms = linux for this package.

About your package: great job with autopatch hardcoded paths. But do you really need qt5.wrapQtAppsHook and qt5.qttools in buildInputs?
