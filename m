From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Fri, 27 Sep 2024 04:04:16 +0000
Message-ID: <343383.c2378358189@nixpkgs.nixlore.dev>
In-Reply-To: <343383@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#issuecomment-2378358189
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@humemm the change doesn't handle a situation when playwright has new minor version in latest release, eg. python module uses driver version 1.47.0 and latest playwright is version 1.48.0, in this case the script must update playwright to 1.47.2 not 1.48.0

> The updated script takes in some positional arguments that are not documented at all and passes an invalid flag to nix store namely --unpack that throws errors and results in hashes for browsers to be stripped and set to an empty string.

The upack was added recently, you probably use older version of nix https://nix.dev/manual/nix/2.24/command-ref/new-cli/nix3-store-prefetch-file#opt-unpack
