From: "angaz" <angaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Sun, 25 Jan 2026 22:11:38 +0000
Message-ID: <332296.c3797318575@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-3797318575
X-GitHub-Login: angaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting my experience here with Home Assistant and the ZBT-2.

I have copied everything into my setup, and I would only get the error that there was no threadboard router found when trying to adopt a device, turns out there's two places in the Home Assistant Android app where you can "sync keys":
1. Settings > Devices & services > Thread > Configure > Send credentials to Home Assistant (I have no clue what this does, it seems useless)
1. Settings > Companion app > Troubleshooting > Sync Thread credentials (This worked)

It took me almost the whole weekend to find that trying hundreds of changes to the deployment, and this finally fixed it and now it's working with this config. All the LLMs just went in circles not knowing what was happening, focusing on all sorts of nonsense.

Some other things that really confused me, and the LLMs:
* This is very relevant, I also ran into this issue: https://github.com/NixOS/nixpkgs/pull/332296/changes#r2061178329
* Having all but one of the IPs on the wpan interface as deprecated seems to be normal.
* If you use one of the log levels with more information, like `info`, or `deubg`, there are lots of log messages that would make you think that something is not working. But the Info `[I]`, and Warning `[W]` messages can be ignored.

I updated the package to the latest version, the one used here is pretty old now, it seems there have been quite a few changes since then.
