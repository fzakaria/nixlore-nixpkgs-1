From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-6.2.3.2056: Schedule shows no events
Date: Thu, 29 May 2025 07:49:05 +0000
Message-ID: <347874.c2918607770@nixpkgs.nixlore.dev>
In-Reply-To: <347874@nixpkgs.nixlore.dev>
References: <347874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347874#issuecomment-2918607770
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying issue turned out to be linked to the calendar integration feature introduced by Zoom around this version.

I have long fixed it by [disabling this integration through a setting available in the online (web-based) Zoom profile](https://support.zoom.com/hc/en/article?id=zm_kb&sysparm_article=KB0069503). This option isn't available in the Zoom Desktop client. Effectively the setting allows reverting to the old behavior where only upcoming meetings are shown.

There were other issues with the scheduling interface. After switching to flakpak many of those also disappeared.

I'm closing this as solved given the original issue was resolved.

For those using flakpak, check if your issues are solved by setting '`ZYPAK_ZYGOTE_STRATEGY_SPAWN=0` in flakpak's container environment. You may need elevated privileges to run `flatpak override --env=ZYPAK_ZYGOTE_STRATEGY_SPAWN=0 us.zoom.Zoom`
