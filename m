From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: prefer `/dev/mapper` paths for mounts
Date: Sun, 13 Jul 2025 12:37:40 +0000
Message-ID: <424814.c3067023822@nixpkgs.nixlore.dev>
In-Reply-To: <424814@nixpkgs.nixlore.dev>
References: <424814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424814#issuecomment-3067023822
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `sfdisk(8)` can copy partition tables too. But I personally think it’s kind of evil to reuse UUIDs like that, because it after all makes them not so UU any more. Things could get screwy if you have two drives with the same UUIDs and plugged them in simultaneously. So copying over everything verbatim but making sure to wipe the previous device so it’s a clean move, or rotating the UUIDs, are the operations that seem okay to me.

But yeah I’m okay dropping that commit if it’s controversial; the LUKS change is the real motivator here.
