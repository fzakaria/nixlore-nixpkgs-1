From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-users-groups.pl dry-activate failure
Date: Wed, 22 Nov 2023 16:26:36 +0000
Message-ID: <269232.c1823090793@nixpkgs.nixlore.dev>
In-Reply-To: <269232@nixpkgs.nixlore.dev>
References: <269232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269232#issuecomment-1823090793
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because I looked in the result and saw the `dry-activate` script and didn't look at it any further.

If `NIXOS_ACTION` should always be set in the activation scripts perhaps it should bail if it isn't set instead of defaulting to a full activation (or whatever other scripts do)

EDIT: also it looks like `switch-to-configuration` currently cannot be used if it can't lock `/run/nixos/switch-to-configuration.lock`, even when dry-activating
