From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: setup logrotate to send kill USR1 signal only once
Date: Sun, 08 Dec 2024 09:02:01 +0000
Message-ID: <362733.c2525548073@nixpkgs.nixlore.dev>
In-Reply-To: <362733@nixpkgs.nixlore.dev>
References: <362733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362733#issuecomment-2525548073
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative fix would be to set `sharedscripts = true;` but there may be people relying on `postrotate` running for each log file. Though this pr would also be a breaking change for people currently using `lastaction`, but probably much less common.
