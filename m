From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud27: 27.1.5 -> 27.1.6, nextcloud26: 26.0.10 -> 26.0.11
Date: Fri, 26 Jan 2024 16:46:23 +0000
Message-ID: <283820.c1912365997@nixpkgs.nixlore.dev>
In-Reply-To: <283820@nixpkgs.nixlore.dev>
References: <283820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283820#issuecomment-1912365997
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll take a look at the davfs2 thingie, but this isn't related to your change, so I'll merge this now.

Now that I think of it, the issue is there for a while (I suspected an unrelated commit to be the cause yesterday) because I think I've seen it already in the past.

Anyways, `/etc/davfs2/secrets` isn't supposed to exist because the test writes its credentials into `/tmp`. No idea why `davfs2` complains, but the file from davfs is clearly readable (otherwise the test would fail), so this is a bug in davfs2 at best and not an issue with this test.
