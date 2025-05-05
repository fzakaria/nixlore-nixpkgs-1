From: "someone-stole-my-name" <someone-stole-my-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Mon, 05 May 2025 18:32:28 +0000
Message-ID: <403310.c2851964302@nixpkgs.nixlore.dev>
In-Reply-To: <403310@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#issuecomment-2851964302
X-GitHub-Login: someone-stole-my-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However there is one thing that I can't understand in your implementation i.e. why you force the user into setting CryptoKadUDPKey. According to what I understood that value is a public key corresponding to a private key contained in cryptkey.dat (inside the configuration directory). It wasn't entirely clear to me before, I've just checked it because of your comment.

iirc the idea was to force the user to do what amule would do for him if the value was unset ([src/Preferences.cpp#L1225](https://github.com/amule-project/amule/blob/4a1b78a2a20095fd7312eaf99f42e439cac41f72/src/Preferences.cpp#L1225)). No idea what's the relationship between `CryptoKadUDPKey` and `cryptkey.dat` tbh. From what I can see they're generating a [randomly seeded RSA](https://github.com/amule-project/amule/blob/4a1b78a2a20095fd7312eaf99f42e439cac41f72/src/ClientCreditsList.cpp#L249) in that file, and there's no relationship between the two values.
