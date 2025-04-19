From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix eval error `option accessed but not defined`
Date: Sat, 19 Apr 2025 05:54:18 +0000
Message-ID: <399966.c2816556667@nixpkgs.nixlore.dev>
In-Reply-To: <399966@nixpkgs.nixlore.dev>
References: <399966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399966#issuecomment-2816556667
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's because we're accessing the source option but conditionally setting it. It needs to be conditional on the file path option. We still don't need to generate a file when someone doesn't supply settings.
