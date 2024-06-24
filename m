From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer-unwrapped: 2024-06-11 -> 2024-06-24
Date: Mon, 24 Jun 2024 13:13:39 +0000
Message-ID: <320489.c2186555930@nixpkgs.nixlore.dev>
In-Reply-To: <320489@nixpkgs.nixlore.dev>
References: <320489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320489#issuecomment-2186555930
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems to have passed just fine on this PR for aarch64-darwin, but not for other systems. https://github.com/NixOS/nixpkgs/pull/320489/checks?check_run_id=26590178164

Oh I don't know we do have it, but just not enforced. I saw a big green ✔️ and the failed tests are marked as neutral hiding in the scroll-able list.

> I think the test is flaky

It is indeed a race condition. Adding some sleep before `hover` request fixes it but that's not ideal. I'm not sure how to reliably synchronize with rust-analyzer and know when the type information is ready before the check. We currently wait for index-completion but turns out it does not always work.

EDIT: I opened a discussion upstream https://github.com/rust-lang/rust-analyzer/discussions/17490 . It should not block this PR though.
