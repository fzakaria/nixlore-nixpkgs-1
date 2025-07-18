From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin and bitcoin-knots (gpg) verification
Date: Fri, 18 Jul 2025 15:18:40 +0000
Message-ID: <425555.c3089828300@nixpkgs.nixlore.dev>
In-Reply-To: <425555@nixpkgs.nixlore.dev>
References: <425555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425555#issuecomment-3089828300
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My primary concern with this design is that if bitcoincore maliciously published an empty `SHA256SUMS.asc` file, or perhaps only signed by one person, that this will still pass the proposed verification step.

In other word, this doesn't enforce a policy that any particular set of parties actually signed the package. 

My secondary concern is the command `sha256sum -c --ignore-missing SHA256SUMS` doesn't actually verify that the `./bitcoin-${finalAttrs.version}.tar.gz` file was among those included in the `sha256sum` check.
