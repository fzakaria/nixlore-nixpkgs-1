From: "LiviaMedeiros" <LiviaMedeiros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages_latest.nodejs
Date: Fri, 15 Nov 2024 10:43:34 +0000
Message-ID: <355919.c2478533803@nixpkgs.nixlore.dev>
In-Reply-To: <355919@nixpkgs.nixlore.dev>
References: <355919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355919#issuecomment-2478533803
X-GitHub-Login: LiviaMedeiros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: I tried running `node` seperately on my system, it assigns 16 nice value to the node interpreter.

Yep, this seems to be the issue. Before https://github.com/nodejs/node/commit/a094a8166cd772f89e92b5deef168e5e599fa815 the test niceness was hardcoded to `10`; and process can't lower its niceness unless you're root.
After applying that commit, it will check current priority and try `19` which should not cause `EACCES`.
