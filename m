From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Wed, 20 May 2026 17:02:24 +0000
Message-ID: <424464.c4500715765@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#issuecomment-4500715765
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess since this module controls the plugin folder by default and that folder is empty (it's in the navidrome derivation) there isn't any harm to turning it on by default. And if you do set the folder you probably expect it to be on anyway.

Originally when this journey started `MemoryDenyWriteExecute` in the systemd unit needed to be flipped to `false` if plugins were enabled. When `0.60.0` was released the new taglib required that to be set to false for base functionality so even that's not a part of the enablement anymore.

I'll create a PR to default to enable plugins and y'all can comment on it if you have concerns!
