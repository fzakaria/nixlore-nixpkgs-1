From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exim: create spoolDir via systemd-tmpfiles
Date: Fri, 28 Feb 2025 13:40:17 +0000
Message-ID: <385623.r2650777078@nixpkgs.nixlore.dev>
In-Reply-To: <385623@nixpkgs.nixlore.dev>
References: <385623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385623#pullrequestreview-2650777078
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think we should use ExecStartPre= with `+` executable prefix to elevate privileges instead, as it keeps the directory creation bound to the service. (I like to be able to fully wipe the service state and have the service come right up on the next run.)
