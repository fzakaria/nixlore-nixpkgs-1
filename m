From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin and bitcoin-knots (gpg) verification
Date: Thu, 14 Aug 2025 13:15:27 +0000
Message-ID: <425555.c3188419276@nixpkgs.nixlore.dev>
In-Reply-To: <425555@nixpkgs.nixlore.dev>
References: <425555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425555#issuecomment-3188419276
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The logic here is that we check all the signatures in `SHA256SUMS.asc`, and if any of them fail, whether or not they are in our list, we fail.  Then we go through the output at make sure that every key in our required list was checked.  If not, then we fail.

Does that sound right?
