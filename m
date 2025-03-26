From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: switch from using umask to install -m
Date: Wed, 26 Mar 2025 17:41:16 +0000
Message-ID: <393418.r2718122419@nixpkgs.nixlore.dev>
In-Reply-To: <393418@nixpkgs.nixlore.dev>
References: <393418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393418#pullrequestreview-2718122419
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Uhm?? This is exactly the opposite of what is recommended in that issue: `install -m` is *not* atomic, so this change is actually introducing a leak. `umask` instead ensures the files are created with the right mode from the beginning.
