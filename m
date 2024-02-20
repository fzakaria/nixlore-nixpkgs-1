From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshBootstrapTools: llvmPackages_11 -> llvmPackages_16
Date: Tue, 20 Feb 2024 15:04:34 +0000
Message-ID: <288977.c1954412044@nixpkgs.nixlore.dev>
In-Reply-To: <288977@nixpkgs.nixlore.dev>
References: <288977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288977#issuecomment-1954412044
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't actually revert my change. The problem was both llvmPackages_11 and llvmPackages (which is now llvmPackages_16) were used after the llvmPackages bump. So this is bumping it correctly.

The more important issue here, IMO, is this will make freshBootstrapTools differ from the actual bootstrap tools used. Now, that can be resolved by switching to these newly built bootstrap tools but that's exactly what we've been putting off until there's a strong enough motivation to do so. Let's batch any other bootstrap tools improvements together so we're not rebuilding the world over a more or less cosmetic change.
