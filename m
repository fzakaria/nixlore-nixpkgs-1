From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncoid: incorrectly detects source dataset as non-existent
Date: Sat, 04 Nov 2023 23:36:20 +0000
Message-ID: <264071.c1793581239@nixpkgs.nixlore.dev>
In-Reply-To: <264071@nixpkgs.nixlore.dev>
References: <264071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264071#issuecomment-1793581239
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like [`PrivateUsers = true;`](https://github.com/NixOS/nixpkgs/blob/231e60ee5c1b1f1fcbec7f867e3f57731ccc661e/nixos/modules/services/backup/syncoid.nix#L372) is the problematic setting here. Disabling it fixes syncoid runs (still not sure _why_ this is an issue, but I'm guessing that maybe private users breaks zfs permissions maybe?)
