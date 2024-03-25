From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM upgrade (?) broke empty password logins
Date: Mon, 25 Mar 2024 19:31:04 +0000
Message-ID: <297920.c2018757269@nixpkgs.nixlore.dev>
In-Reply-To: <297920@nixpkgs.nixlore.dev>
References: <297920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297920#issuecomment-2018757269
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected `linux-pam` down to https://github.com/linux-pam/linux-pam/commit/b3020da7da384d769f27a8713257fbe1001878be `pam_unix/passverify: always run the helper to obtain shadow password file entries`.

Proposed a patch revert for `nixpkgs` as https://github.com/NixOS/nixpkgs/pull/298994
