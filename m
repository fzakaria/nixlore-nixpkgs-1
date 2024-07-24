From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Wed, 24 Jul 2024 05:13:21 +0000
Message-ID: <310474.c2246911954@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2246911954
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gador  I'm not sure but I remember that todesk daemon tries to modify user's config in ~/.local/share/todesk and so on. After all, I'm not sure if this is worked and I don't have any NixOS to test. 

The daemon at the very least needs read access to /var/lib/todesk. Why would the daemon change local user settings? It would make sense for the App to do so. 

When I tried in a VM, the content of the config changed inside /var/lib/todesk when I changed settings in the Todesk App. So in my understanding, this is the config that is read, written to, and used.

Are you on a non NixOS system with nix installed? If so, you could use a VM to develop NixOS modules and test them 😉
