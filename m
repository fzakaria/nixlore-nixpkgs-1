From: "mrgiles" <mrgiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k8sgpt: 0.3.30 -> 0.3.41; move to by-name
Date: Mon, 21 Oct 2024 01:22:36 +0000
Message-ID: <348479.c2425368024@nixpkgs.nixlore.dev>
In-Reply-To: <348479@nixpkgs.nixlore.dev>
References: <348479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348479#issuecomment-2425368024
X-GitHub-Login: mrgiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing different solutions. I think that skipping the `trivy` test is less disruptive than introducing those Go variables that I proposed before. I can confirm that the `k8sgpt` binary builds locally and that it works, including the `trivy` integration.

I'm stuck now with failing new `nixpkgs-review` tests because of [this PR](https://github.com/NixOS/nixpkgs/pull/349892) that I've just found while looking for why my tests were failing. Once this is solved, I will re-run the build tests and post the results.

I didn't post the issue upstream because I tested building `k8sgpt` directly from their repo and it works, so it seems like it's a Nix packages build issue.
