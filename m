From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpq: init at 17.2
Date: Sat, 18 Jan 2025 22:55:14 +0000
Message-ID: <359659.r2560683980@nixpkgs.nixlore.dev>
In-Reply-To: <359659@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659#pullrequestreview-2560683980
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change itself looks good to me.

After re-reading https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-1987309421 I'm not sure if I consider the status quo that bad: packages like psycopg or pdo_pgsql only depend on the lib output at runtime which is effectively libpq already. The static build seems to produce static libraries successfully as well nowadays. Regarding dependency concerns, one may still work with `outputChecks`.

OTOH with another postgresql package that's then used for the test hook we could allow shipping all server updates to master directly. But then again, we could also ship security updates to staging-next directly to speed things up a bit.

I'm not sure.
I'm slightly leaning towards this solution, but figured it'd make sense to share my thoughts from review before merging (hoping that we didn't discuss this before and I just didn't find the thread again), not after.
