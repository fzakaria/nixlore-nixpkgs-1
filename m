From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exim: create spoolDir as home directory
Date: Fri, 28 Feb 2025 13:40:47 +0000
Message-ID: <385624.r2650778278@nixpkgs.nixlore.dev>
In-Reply-To: <385624@nixpkgs.nixlore.dev>
References: <385624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385624#pullrequestreview-2650778278
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think we should use ExecStartPre= with `+` executable prefix to elevate privileges instead, as it keeps the directory creation bound to the service. (I like to be able to fully wipe the service state and have the service come right up on the next run.)
