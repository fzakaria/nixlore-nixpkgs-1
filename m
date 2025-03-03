From: "kasimeka" <kasimeka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_eslint=5Fd:_Failed_to_start_daemon_=E2=80=93_Error:_Timed_o?= =?utf-8?q?ut_waiting_for_config?=
Date: Mon, 03 Mar 2025 06:17:15 +0000
Message-ID: <384888.c2693381737@nixpkgs.nixlore.dev>
In-Reply-To: <384888@nixpkgs.nixlore.dev>
References: <384888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384888#issuecomment-2693381737
X-GitHub-Login: kasimeka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since `eslint_d` assumes it's gonna use each project's `node_modules` (hence the RW access), i ran `nix run nixpkgs#pnpm -- i` in my project then `eslint_d` started working normally in that project. another workaround for the issue is having an empty node project with eslint in it and settig an env var `ESLINT_D_ROOT=<that project's path>` so it becomes the central `eslint` install instead of `eslint_d`'s fallback one.
