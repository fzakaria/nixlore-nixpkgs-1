From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix rarely occurring tar.xz decompression issues
Date: Mon, 12 Feb 2024 22:08:59 +0000
Message-ID: <286721.c1939676844@nixpkgs.nixlore.dev>
In-Reply-To: <286721@nixpkgs.nixlore.dev>
References: <286721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286721#issuecomment-1939676844
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it happens consistently when building `libpng` on `23.11` (so #263446 shouldn't matter). Pretty sure it depends on CPU utilization because in CI it always works on second attempt when the binary cache is enabled. But as soon as I disable the binary cache (so as a result there are multiple concurrent builds), it consistently fails.
