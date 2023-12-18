From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: force-unwrap file handles in `swift-tools-support-core`
Date: Mon, 18 Dec 2023 08:35:38 +0000
Message-ID: <269015.r1786132476@nixpkgs.nixlore.dev>
In-Reply-To: <269015@nixpkgs.nixlore.dev>
References: <269015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269015#pullrequestreview-1786132476
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The file handles are guaranteed to be non-`nil` at the point of unwrapping (otherwise the defer statements would not be reached) so force unwrapping them is sane.
I've tested the commits from this PR locally (rebased onto current nixos-unstable) on my Linux x86_64 machine and `swift-tools-support-core` and with it also `swiftpm` build for me and can be used to successfully build a swift package.

Thanks for making the PR :)

Reviewed-by: hcsch <hcsch@users.noreply.github.com>
