From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vale-ls: init at 0.3.7
Date: Fri, 15 Mar 2024 15:36:24 +0000
Message-ID: <288450.c1999925161@nixpkgs.nixlore.dev>
In-Reply-To: <288450@nixpkgs.nixlore.dev>
References: <288450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288450#issuecomment-1999925161
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `utils::tests::arch` test fails on aarch64-linux. [Looks like upstream didn't account for the existence of this architecture.](https://github.com/errata-ai/vale-ls/blob/473e16bc88ec48b35e2bd208adc174878c4d5396/src/utils.rs#L158-L165)

The test can be skipped on that architecture, since it relates to the "download `vale` at runtime" functionality. The lack of that feature for aarch64-linux won't be a problem if we wrap the executable as I suggested in another comment.
