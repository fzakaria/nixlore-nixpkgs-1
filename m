From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Run OCR tasks in parallel
Date: Mon, 12 May 2025 21:35:36 +0000
Message-ID: <406517.c2874216844@nixpkgs.nixlore.dev>
In-Reply-To: <406517@nixpkgs.nixlore.dev>
References: <406517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406517#issuecomment-2874216844
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `OMP_THREAD_LIMIT` only seems to impose an additional limit on tesseract's usage of (by default) 4 threads. Setting it to 1 limits it to 1, setting it to 40 still has it stuck with 4. And considering that we don't impose this limit already, it would allow us to worsen the performance.
