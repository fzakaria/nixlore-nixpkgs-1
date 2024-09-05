From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: devendor OpenSSL from Rust packages
Date: Thu, 05 Sep 2024 14:11:04 +0000
Message-ID: <339805.r2283194289@nixpkgs.nixlore.dev>
In-Reply-To: <339805@nixpkgs.nixlore.dev>
References: <339805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339805#pullrequestreview-2283194289
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks basically good! Rust rework please save us… 

Do you think it might make sense to set `OPENSSL_NO_VENDOR` (and other ubiquitous vendoring variables) by default in the Rust hooks to help prevent this kind of thing before we actually fix Rust packaging?

One significant nit: packages that depend on `Security` on Darwin should almost certainly not depend on `openssl` on Darwin; I would conditionalize those on `!stdenv.isDarwin`.
