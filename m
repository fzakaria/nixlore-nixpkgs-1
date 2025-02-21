From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations."name".uwsgiPass option and use it
Date: Fri, 21 Feb 2025 13:02:31 +0000
Message-ID: <346776.r2632983471@nixpkgs.nixlore.dev>
In-Reply-To: <346776@nixpkgs.nixlore.dev>
References: <346776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346776#pullrequestreview-2632983471
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So, I think @gdamjan has a point here: uwsgi_pass isn't http, but uwsgi, so we don't have the issue that the http scheme, server etc. is wrong because it's just a proxied, internal request. I'm not even sure if it's correct in case of `X-Forwarded-For` since we don't have a changed client IP since nginx sets `REMOTE_ADDR` correctly.

To avoid another feedback loop, I decided to push a change to this branch that removes this portion. If you're OK with this @SuperSandro2000, I'd merge.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
