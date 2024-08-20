From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.blessings: drop
Date: Tue, 20 Aug 2024 20:31:31 +0000
Message-ID: <336152.c2299712705@nixpkgs.nixlore.dev>
In-Reply-To: <336152@nixpkgs.nixlore.dev>
References: <336152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336152#issuecomment-2299712705
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package seems to be somewhat famously unmaintained, and there is a maintained fork in the form of [Blessed](https://github.com/jquast/blessed) that already uses pytest. We already have a `python3Packages.blessed` package; perhaps we can simply remove this. In‐tree users:

* `cbeams`: Doesn’t look very maintained, but [`terminal.py`](https://github.com/tartley/cbeams/blob/516d1f708c7d187b9a32c40e96745d31bfe3b472/cbeams/terminal.py) seems simple enough that I expect the port is simple.
* `python3Packages.invocations`: https://github.com/pyinvoke/invocations/issues/38, looks like probably a one‐line import change to port to Blessed.
* `python3Packages.ronin`: Build system with no commits for 7 years and no in‐tree users, not exposed in the top‐level package set, ditto on the port but we can probably just drop this.
* `python3Packages.reportengine`: Marked as broken, unmaintained‐ish upstream, and could potentially just be dropped, but ditto on the port.
