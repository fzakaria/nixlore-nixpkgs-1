From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/caddy: Fix default log file for http:// hostnames
Date: Tue, 07 Jan 2025 15:54:58 +0000
Message-ID: <371802.c2575641824@nixpkgs.nixlore.dev>
In-Reply-To: <371802@nixpkgs.nixlore.dev>
References: <371802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371802#issuecomment-2575641824
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be relevant: https://github.com/caddyserver/caddy/issues/6766

> I could not run nixosTests.caddy due to an unrelated error

This might be caused by https://github.com/NixOS/nixpkgs/blob/5634f525871a783afec82eb00e538c23a357258a/nixos/tests/caddy.nix#L73

I added this tests to ensure caddy with plugins don't regress overtime, but it seems that we need to update this hash every time there's been an update. The test was able to successfully run for that update PR because of the hash didn't change and it just used the cached version...
