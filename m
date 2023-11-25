From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Skip `sqlite3_bind_bug68849.phpt` php unit test on i686 linux
Date: Sat, 25 Nov 2023 15:49:38 +0000
Message-ID: <269897.c1826361790@nixpkgs.nixlore.dev>
In-Reply-To: <269897@nixpkgs.nixlore.dev>
References: <269897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269897#issuecomment-1826361790
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @drupol 

I actually discussed this with @infinisil -- the motivation was that the patch should fail if someone alters (and thus presumably fixes) the test. The idea is that there's an actionable "notification"  if the situation improves (through a broken build), whereas `rm`ing the test would continue to do so unless someone stays on top of the issue and remembers to clean it up later on (and thus forever ignore this test if that doesn't happen).
