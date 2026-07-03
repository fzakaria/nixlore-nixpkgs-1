From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: setup logrotate to send kill USR1 signal only once
Date: Fri, 03 Jul 2026 16:38:03 +0000
Message-ID: <362733.r4627133584@nixpkgs.nixlore.dev>
In-Reply-To: <362733@nixpkgs.nixlore.dev>
References: <362733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362733#pullrequestreview-4627133584
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

From what I can see, `lastaction` seems to not be the correct way to do this. I agree that with `delaycompress = true` we can just signal `USR1` once to NGINX and save some time.
After some minutes of research I found out, ~nobody seems to use `lastaction` for NGINX and it's intent is more about post-processing stuff. The semantically more correct way to do this is by setting `sharedscripts = true`, that's also how our Apache httpd modules does it.

As the PR is quite old, please tell me if you want to proceed with this or whether I should open a new one (I need to do some tests however if I understood everything correctly that this works).
