From: "nevdelap" <nevdelap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_code-server_4.91.1_=E2=86=92_4.96.2?=
Date: Sat, 22 Mar 2025 08:25:20 +0000
Message-ID: <361349.c2745139323@nixpkgs.nixlore.dev>
In-Reply-To: <361349@nixpkgs.nixlore.dev>
References: <361349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361349#issuecomment-2745139323
X-GitHub-Login: nevdelap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for working on this. I've been trying to figure it out myself and didn't realise it was going to require so many changes until seeing your changes so far @code-asher. Silly me, I thought I'd just have to change the version, the commit, and the hashes and it might work. 🤪 I've been playing with NixOS for less than a day.

For what it is worth, I did find that the ugly 7 lines to remove the builtInExtensions can be replaced with this one line.

`jq '.builtInExtensions = []' ./lib/vscode/product.json | sponge ./lib/vscode/product.json`
