From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grafana broken on `{aarch64, x864_64}-darwin`
Date: Tue, 04 Jun 2024 12:58:45 +0000
Message-ID: <316954.c2147474361@nixpkgs.nixlore.dev>
In-Reply-To: <316954@nixpkgs.nixlore.dev>
References: <316954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316954#issuecomment-2147474361
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, as a workaround you should be able to use Grafana from 24.05 where we decided to not ship v11 yet, so it's still buildable for Darwin.

> Creating this issue to see if we can find a solution for darwin too.

I think it's super-questionable in the first place that `nx` just fails when being executed in a CI environment w/o a proper tty.

I won't have the time for another side-quest here, but if you have time for it, I'd recommend to try fixing `nx` (https://github.com/nrwl/nx/issues/22445) and make sure it gets added into Grafana (though we may be able to sneak a newer `nx` into the build in one way or another when there's a fix accepted upstream).
