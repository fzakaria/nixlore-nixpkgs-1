From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis: 5.0.9 -> 7.0.1
Date: Sun, 23 Feb 2025 10:00:58 +0000
Message-ID: <384343.c2676749898@nixpkgs.nixlore.dev>
In-Reply-To: <384343@nixpkgs.nixlore.dev>
References: <384343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384343#issuecomment-2676749898
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your help! But we might have more to consider for this upgrade:

1. The version of `ocis.web` also requires an update. Specifically, for version 7.0.1, it should be updated to 11.0.7.
2. Running `ocis init` and `ocis server` after build does not work currently, as the page at 127.0.0.1:9200 gives a 404 error. Possibly due to the outdated frontend package.
3. I noticed that the [6.0.0 release notes](https://doc.owncloud.com/ocis_release_notes.html#migration) mention that a clean slate is required for migration. Given this, we might want to consider creating a separate package, ocis_7, as this seems like a backward-incompatible upgrade. 
4. Maybe we should consider upgrading `ocis-bin` at the same time. It would be weird if `ocis-bin` and `ocis` have different major version.
