From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub actions may fail with refs/pull/<number>/merge not found when PR is merged immediately after changing title
Date: Mon, 16 Dec 2024 19:25:46 +0000
Message-ID: <365382.c2546457798@nixpkgs.nixlore.dev>
In-Reply-To: <365382@nixpkgs.nixlore.dev>
References: <365382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365382#issuecomment-2546457798
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only the [first link](https://github.com/NixOS/nixpkgs/actions/runs/12339697729) is an instance of the problem with `refs/pull/<number>/merge`, and that is fixed on master with https://github.com/NixOS/nixpkgs/pull/364338! So that just needs a backport :)

The other three failed because they ran on an intermediate commit (https://github.com/NixOS/nixpkgs/commit/4f9ec4fb6d045cc2ed36d921f9fa8792b63c5e2a) that didn't have the `ffmpeg` argument which you [later force pushed](https://github.com/NixOS/nixpkgs/compare/4f9ec4fb6d045cc2ed36d921f9fa8792b63c5e2a..b42224fbbf424b50b61fbf09e7c0e3e5221852ce).
