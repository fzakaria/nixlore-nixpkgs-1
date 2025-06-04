From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox: 4.3.5 -> 4.3.6
Date: Wed, 04 Jun 2025 16:58:28 +0000
Message-ID: <405880.c2940757749@nixpkgs.nixlore.dev>
In-Reply-To: <405880@nixpkgs.nixlore.dev>
References: <405880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405880#issuecomment-2940757749
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 yes, we can. I can do it when I have the time, but if someone else wants to do it, it'll probably be faster.

@wolfgangwalther you're right that we don't need to support multiple version of the package. The way it's done today isn't to give the choice of which version of NetBox to use. It's more to do with warning the user that the upgrade has breaking changes.

So when the user upgrades from 24.11 to 25.05, they'll get a eval error, saying "there's breaking changes in NetBox, look at the release notes, do what you have to do, then edit your NixOS config to say that you've done your pre-upgrade tasks."

We can definitely do this without having to support multiple NetBox versions, for example with `services.netbox.release = "4.2";`, but I haven't seen any service doing that. Right now it's the most "expected" way of doing things.

But my guess is that we're not the only ones in this scenario, do you all know of some service doing something like this?
