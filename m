From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.9.2 -> 0.10.2
Date: Wed, 30 Apr 2025 16:10:12 +0000
Message-ID: <403082.c2842512051@nixpkgs.nixlore.dev>
In-Reply-To: <403082@nixpkgs.nixlore.dev>
References: <403082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403082#issuecomment-2842512051
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, when running the app and clicking `guest` I get this exception:
>
> Not sure if its an upstream bug or a packaging issue. Asking on their discord.

The upstream devs believe this is related to a fix for path resolution in the new version. It seems I must've had a broken path saved in my existing NexusMods.App config.

> A while ago we've fixed an oversight in our paths library, it's now more strict. I'm guessing you have bad data in the DB which fails to load with the new stricter rules
> The FOMOD installer was broken for Cyberpunk due to that oversight, the PR to fix that is https://github.com/Nexus-Mods/NexusMods.App/pull/2905
> You probably added Cyberpunk and installed a FOMOD which the previous version which had the broken code that resulted in now invalid data
> — @erri120

Running `NexusMods.App uninstall-app` also prints the same exception, however it has successfully un-installed enough of my config to now use the new version without issues.
