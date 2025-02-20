From: "Eddio0141" <Eddio0141@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: hints
Date: Thu, 20 Feb 2025 12:00:53 +0000
Message-ID: <376993.c2671294155@nixpkgs.nixlore.dev>
In-Reply-To: <376993@nixpkgs.nixlore.dev>
References: <376993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376993#issuecomment-2671294155
X-GitHub-Login: Eddio0141
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of now, it seems like it now has its own daemon to run instead of ydotool
setup.py is also trying to write a user service to run it, not sure if that's a problem

https://github.com/AlfredoSequeida/hints/blob/4bf8d80e4d499220b4a63d0abf7d4d1e93a160ee/setup.py#L63

`HINTS_EXPECTED_BIN_DIR` is needed to be set for setup.py though at least

Also, patches are needed for wms like hyprland
Right now the regex fails to match against hyprland due to the process name being the wrapped name
https://github.com/AlfredoSequeida/hints/blob/4bf8d80e4d499220b4a63d0abf7d4d1e93a160ee/hints/hints.py#L297
(perhaps change to also find the wrapped executable names for future proofing?)
