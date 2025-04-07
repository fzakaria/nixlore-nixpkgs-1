From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.hypothesis: HealthCheck.too_slow causes spurious test failures
Date: Mon, 07 Apr 2025 13:04:49 +0000
Message-ID: <393637.c2783272493@nixpkgs.nixlore.dev>
In-Reply-To: <393637@nixpkgs.nixlore.dev>
References: <393637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393637#issuecomment-2783272493
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it turns out upstream already has a CI profile :)

Defined here: https://github.com/HypothesisWorks/hypothesis/blob/hypothesis-python-6.130.9/hypothesis-python/src/hypothesis/_settings.py#L816-L824
Activated if: https://github.com/HypothesisWorks/hypothesis/blob/hypothesis-python-6.130.9/hypothesis-python/src/hypothesis/_settings.py#L756

So we would only need to set `CI` or `TF_BUILD` in hypothesis' setup hook.
