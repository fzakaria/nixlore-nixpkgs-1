From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc: `pandoc server` responds `Could not find data file data/data/abbreviations`
Date: Wed, 29 Jan 2025 11:22:21 +0000
Message-ID: <377637.c2621372953@nixpkgs.nixlore.dev>
In-Reply-To: <377637@nixpkgs.nixlore.dev>
References: <377637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377637#issuecomment-2621372953
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, the point is this: When the executable got migrated from pandoc to pandoc-cli we also moved the override to add the embed cabal flag from pandoc to pandoc-cli. That was plain wrong, because pandoc-cli does not have that flag. We need instead to apply it to pandoc itself.
