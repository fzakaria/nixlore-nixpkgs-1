From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: setup logrotate to send kill USR1 signal only once
Date: Sun, 05 Jul 2026 14:00:37 +0000
Message-ID: <362733.c4886302056@nixpkgs.nixlore.dev>
In-Reply-To: <362733@nixpkgs.nixlore.dev>
References: <362733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362733#issuecomment-4886302056
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The semantically more correct way to do this is by setting `sharedscripts = true`

agreed. Updated the PR.

>  with `delaycompress = true` we can just signal USR1 once to NGINX and save some time.

From what I have seen, even with `delaycompress = false` and `sharedscripts = true`, the `postrotate` script is run before compression of the newly rotated log files (only the old logs files may be compressed before  `postrotate`).
