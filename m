From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{mautrix,matrix-nio}: add `withOlm` flags
Date: Sun, 25 Aug 2024 05:54:32 +0000
Message-ID: <336901.c2308666915@nixpkgs.nixlore.dev>
In-Reply-To: <336901@nixpkgs.nixlore.dev>
References: <336901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336901#issuecomment-2308666915
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I made this more normal and just added `withOlm` flags. This is recommended against in the Python documentation because it can result in conflicting versions, but it seems to be the only approach that lets us continue to run the encryption‐related tests when the functionality is going to be exercised without weird hacks. The result looks like an okay compromise to me now and should clear up the issues. It’s possible that I missed a package expecting the E2E functionality when adding the overrides, but I tried to be thorough. I’d appreciate it if you could take a look, @AndrewKvalheim @antifuchs.

Once this is merged and backported I’ll go ahead with https://github.com/NixOS/nixpkgs/pull/335189, as the fallout so far seems to have been minimal except for the mistake with `element-desktop` and these Python libraries.

Result of `nixpkgs-review pr 336901` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages built:

- heisenbridge
- heisenbridge.dist
- home-assistant-component-tests.matrix
- python311Packages.matrix-nio
- python311Packages.matrix-nio.dist
- python311Packages.mautrix (python311Packages.mautrix-appservice)
- python311Packages.mautrix.dist (python311Packages.mautrix-appservice.dist)
- python311Packages.zulip
- python311Packages.zulip.dist
- python312Packages.matrix-nio
- python312Packages.matrix-nio.dist
- python312Packages.mautrix (python312Packages.mautrix-appservice)
- python312Packages.mautrix.dist (python312Packages.mautrix-appservice.dist)
- python312Packages.zulip
- python312Packages.zulip.dist
- visidata
- visidata.dist
- zulip-term
- zulip-term.dist

Result of `nixpkgs-review pr 336901 --extra-nixpkgs-config '{ allowInsecurePredicate = x: true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  36 packages built:

- heisenbridge
- heisenbridge.dist
- home-assistant-component-tests.matrix
- matrix-commander
- matrix-commander.dist
- maubot (python312Packages.maubot)
- maubot.dist (python312Packages.maubot.dist)
- mautrix-facebook
- mautrix-facebook.dist
- mautrix-googlechat
- mautrix-googlechat.dist
- mautrix-telegram
- mautrix-telegram.dist
- opsdroid
- opsdroid.dist
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist
- python311Packages.matrix-nio
- python311Packages.matrix-nio.dist
- python311Packages.mautrix (python311Packages.mautrix-appservice)
- python311Packages.mautrix.dist (python311Packages.mautrix-appservice.dist)
- python311Packages.zulip
- python311Packages.zulip.dist
- python312Packages.matrix-nio
- python312Packages.matrix-nio.dist
- python312Packages.mautrix (python312Packages.mautrix-appservice)
- python312Packages.mautrix.dist (python312Packages.mautrix-appservice.dist)
- python312Packages.zulip
- python312Packages.zulip.dist
- visidata
- visidata.dist
- weechatScripts.weechat-matrix
- zulip-term
- zulip-term.dist
