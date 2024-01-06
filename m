From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rephrase versioning requirements on OBS
Date: Sat, 06 Jan 2024 08:30:48 +0000
Message-ID: <279056.c1879594022@nixpkgs.nixlore.dev>
In-Reply-To: <279056@nixpkgs.nixlore.dev>
References: <279056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279056#issuecomment-1879594022
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! Two remarks on your PR. First, as noted by the bot, you should work against master, not any of the other branches.

Second, your PR is wrong from my understanding. OBS 28 does offer websockets by default, yes, and the main plugin is not needed in that case, however the current websockets aren't "legacy websockets" and some programs still need those. This is covered by https://github.com/obsproject/obs-websocket/releases/tag/4.9.1-compat which this package is actually about:

> Install this version only if you require legacy 4.9.1 protocol support and are using OBS 28.0.0 or above

The built-in websockets version is 5 I believe and it's not perfectly downwards compatible, which is why this exists in the first place.
