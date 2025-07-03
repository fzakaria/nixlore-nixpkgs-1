From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Thu, 03 Jul 2025 19:41:57 +0000
Message-ID: <420888.c3033416801@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3033416801
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I would not use `env` like this. And having `customLogo` and `customBranding` is confusing. Even more so that `customLogo` now needs to be a directory with `share/icons/hicolor/*x*/apps/nix-snowflake.png`

I'm proposing to land it very much like it is at nixos-apple-silicon:

https://github.com/nix-community/nixos-apple-silicon/blob/3ddc251d2acce5019b0fa770e224d068610a34e4/apple-silicon-support/packages/m1n1/default.nix#L65-L73

This is currently a lot of feature-creep, which is not necessary to reduce the amount of custom packages.

In a followup PR, once this has trickled through and we can make sure this is the expression being used, we could debate on adding another consumer of this tooling, setting `customLogo` to a NixOS-branded one, but that's all for later.
