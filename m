From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: crash on launch (missing paths/libs?)
Date: Sun, 13 Apr 2025 08:57:38 +0000
Message-ID: <392992.c2799867278@nixpkgs.nixlore.dev>
In-Reply-To: <392992@nixpkgs.nixlore.dev>
References: <392992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392992#issuecomment-2799867278
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, most likely @toastal you have `security.rtkit.enable = true;`, which is what causes the issues. A commit in Pipewire enables RT by default, and Mumble hangs for too long, so it gets killed by rtkit.

Disable rtkit for now, and add yourself to the pipewire group, and you should be good to go. I've said this on the upstream issue.
