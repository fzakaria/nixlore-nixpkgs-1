From: "reedkrantz" <reedkrantz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services/backup/restic: add setting privateTmp
Date: Wed, 05 Aug 2026 20:12:33 +0000
Message-ID: <319824.c5196824758@nixpkgs.nixlore.dev>
In-Reply-To: <319824@nixpkgs.nixlore.dev>
References: <319824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319824#issuecomment-5196824758
X-GitHub-Login: reedkrantz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting PrivateTmp to false is needed to solve #415635. I'm not really sure why someone would really care for it to be on given that it's the only sandboxed path. After a quick `ls` on my system I don't even think that restic uses /tmp so maybe PrivateTmp should just not be set given it's issues.
