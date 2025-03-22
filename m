From: "ImLynxie" <ImLynxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport of #389509 to release 24.11
Date: Sat, 22 Mar 2025 17:40:50 +0000
Message-ID: <389756.c2745381621@nixpkgs.nixlore.dev>
In-Reply-To: <389756@nixpkgs.nixlore.dev>
References: <389756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389756#issuecomment-2745381621
X-GitHub-Login: ImLynxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have one concern though, why do earlier plugin versions within the plugins.json get overwritten, this should never be the case in my opinion. If a newer plugin version gets detected, a new entry should be added under said plugin, if done this way this would also maintain backwards compatibility. 

The reason being is that when the end-user is specifying plugins to be built with thier IDE, they specify which IDE package they're using, which in turn determines which version of the plugin gets built with the IDE. 

There most certainly are flaws with how plugins are added and maintained, and these are issues that should be looked at, because the way things are done currently aren't intuitive.
