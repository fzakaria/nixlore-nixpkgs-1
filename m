From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocache: disable testing on Darwin due to redisTestHook not connecting
Date: Wed, 14 May 2025 23:08:03 +0000
Message-ID: <406045.c2881791707@nixpkgs.nixlore.dev>
In-Reply-To: <406045@nixpkgs.nixlore.dev>
References: <406045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406045#issuecomment-2881791707
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle the failure was in multiple time-sensitive tests with very short time to live. When one of them failed, it didn't close the transaction with valkey correctly, thus leaving `redis.sock` unavailable for the next test. The only remedy I found was to reboot (!).
