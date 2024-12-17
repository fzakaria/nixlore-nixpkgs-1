From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnuradio3_8: remove
Date: Tue, 17 Dec 2024 10:17:02 +0000
Message-ID: <356976.c2548057338@nixpkgs.nixlore.dev>
In-Reply-To: <356976@nixpkgs.nixlore.dev>
References: <356976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356976#issuecomment-2548057338
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK now that `staging-next` is pretty baked, I included https://github.com/NixOS/nixpkgs/pull/365839 and I noticed I get different GR headers related errors. Then I switched qradiolink to the `gr_3.10` branch, and I only had to add `log4cpp` to the `buildInputs` and the build succeeded (upstream is probably still relying on the old log library although GR is using `spdlog` nowadays).

@markuskowa if you want to test `qradiolink` before `staging-next` reaches `master`, you should be able to simply `rebase` this PR to current `staging-next` (but don't forget to also include https://github.com/NixOS/nixpkgs/pull/365839 ). I think this PR should be ready once `staging-next` reaches `master`.
