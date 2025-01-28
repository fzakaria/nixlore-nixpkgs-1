From: "philpennock" <philpennock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: fix config validation to avoid check at build time
Date: Tue, 28 Jan 2025 20:36:58 +0000
Message-ID: <375886.r2579364208@nixpkgs.nixlore.dev>
In-Reply-To: <375886@nixpkgs.nixlore.dev>
References: <375886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375886#pullrequestreview-2579364208
X-GitHub-Login: philpennock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the caveat that I'm not a Nix person ...
So I think there's a problem here: with this change, nothing is populating the configfile copy in `$out` and the systemd unit file is being pointed at the one entirely inside the static FS layer, so this looks like a breaking change in the ability of administrators to make changes to the runtime configuration files?  How much of an issue that is, is cultural, but it's forcing a stricter immutability standard onto the config file for all users, which seems a bit iffy?  But if that's what NixOS always does, then fine.

Recapping my understanding: the logic as before-PR is correct, as long as there are no mixin dependencies upon external files, but the moment that you mix in those dependencies then the logic is broken.  What the PR does in terms of deferring the syntax check to systemd pre-start time looks absolutely correct: the build layer can't depend upon host generated/provisioned live files such as TLS keys.

So my concern is around making sure there's no regression in the ability of admins to edit their config files.
