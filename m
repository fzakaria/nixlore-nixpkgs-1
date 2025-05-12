From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [24.11] electron{-source,-bin,-chromedriver}: updates, electron-{bin,source,chromedriver}_36: init at 36.1.0
Date: Mon, 12 May 2025 16:12:02 +0000
Message-ID: <406425.c2873175045@nixpkgs.nixlore.dev>
In-Reply-To: <406425@nixpkgs.nixlore.dev>
References: <406425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406425#issuecomment-2873175045
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the hashes of `electron-bin_{33,34,35,36}.headers` are incorrect, even before this PR.

Are you copying the hashes from the master branch PRs? Because that's not the same...
(master has `nix-prefetch-url --unpack $url` but release-24.11 has `nix-prefetch-url $url`)

Seems like we missed this issue because it's not part of the build closure.
Well, not like anyone's really using `.headers` in this branch.
