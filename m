From: "evverx" <evverx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: apply patch for CVE-2023-38469, CVE-2023-38470, CVE-2023-38471, CVE-2023-38472 and CVE-2023-38473
Date: Mon, 04 Dec 2023 16:52:10 +0000
Message-ID: <269599.c1839059467@nixpkgs.nixlore.dev>
In-Reply-To: <269599@nixpkgs.nixlore.dev>
References: <269599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269599#issuecomment-1839059467
X-GitHub-Login: evverx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As no release appears to be imminent...

The plan is to let avahi being fuzzed before cutting the release to make sure patches fully fix issues (and don't introduce regressions). For example https://github.com/avahi/avahi/commit/20dec84b2480821704258bc908e7b2bd2e883b24 was found after https://github.com/avahi/avahi/commit/94cb6489114636940ac683515417990b55b5d66c was merged and ideally they should be backported together to fully address all the "normalize_name" issues.

https://github.com/avahi/avahi/commit/93b14365c1c1e04efd1a890e8caa01a2a514bfd8, https://github.com/avahi/avahi/commit/2b6d3e99579e3b6e9619708fad8ad8e07ada8218, https://github.com/avahi/avahi/commit/177d75e8c43be45a8383d794ce4084dd5d600a9e fall into that category too.
