From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-packages: move to new cargo fetcher
Date: Sun, 17 Nov 2024 07:32:05 +0000
Message-ID: <356539.c2480990635@nixpkgs.nixlore.dev>
In-Reply-To: <356539@nixpkgs.nixlore.dev>
References: <356539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356539#issuecomment-2480990635
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There still seems to be an issue with git fetching, maybe submodule related.

You can see in the logs that the call to nix-prefetch-git caused the build faliure.

Seeing a lot of http 403 codes.

Originally git repos were fetched sequentially outside of the multiprocessing part. Maybe I should restore the logic to be like that.
