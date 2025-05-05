From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Mon, 05 May 2025 17:47:09 +0000
Message-ID: <403310.c2851841229@nixpkgs.nixlore.dev>
In-Reply-To: <403310@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#issuecomment-2851841229
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@someone-stole-my-name  Cool! Thanks for the quick answer, I had no idea you've already worked on that, I will definitely steal from your module.
Let me know if you want to be added to maintainers.

However there is one thing that I can't understand in your implementation i.e. why you force the user into setting `CryptoKadUDPKey`. According to what I understood that value is a public key corresponding to a private key contained in `cryptkey.dat` (inside the configuration directory). It wasn't entirely clear to me before, I've just checked it because of your comment.

I've just edited my module, now there is an assertion that forces the user into *not* setting that key. Then, when aMule is first started I noticed that it edits the configuration file populating that value and creates the `cryptkey.dat`.

Does this make sense to you?
