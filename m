From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Fri, 14 Mar 2025 17:11:04 +0000
Message-ID: <384323.c2725279430@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#issuecomment-2725279430
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same changes, but I removed the `passthru.updateScript` attribute because ruffle follows a nightly unstable release cycle so automatic updates don't really make sense (unless we want automatic PRs every few days)

Actually, fine with me as long as it actually works and we can use the mergebot workflow most of the time; e.g. as long as it doesn't add any burden on anyone outside of us. I mainly avoided it because I was worried about flooding nixpkgs with PRs but I think Servo is using this workflow and has the exact same situation. It seems like the bot handles it OK, although I'm not exactly sure at what frequency it will check, how it deduplicates updates, etc. Does anyone know who the right person to ask here is?

Still, would be a bit better if we had a NixOS test for Ruffle to make sure it can load in Wayland, XWayland, play an SWF and output audio. This actually would be pretty easy to write (two of my personal projects outside of Nixpkgs have tests like this), I've just been lazy. Maybe we should do that first.
