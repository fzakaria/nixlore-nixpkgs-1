From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: deprecate sha256 attribute in fetchers in favor of hash = "<SRI hash>"
Date: Tue, 09 Jul 2024 17:10:22 +0000
Message-ID: <325892.c2218253886@nixpkgs.nixlore.dev>
In-Reply-To: <325892@nixpkgs.nixlore.dev>
References: <325892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325892#issuecomment-2218253886
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`@emilazy` I usually just use `""` honestly, as Aleksanaa mentioned.

Anyway, discussing strategy: should we remove the usages first for a given fetcher, before we add the warnings?

And your example bash script, it may work safely for something like `cargoHash` as you did in <https://github.com/NixOS/nixpkgs/pull/323983>, because we know it will only affect the rust builder/fetcher. But sometimes people use custom builders and scripts (especially update scripts) that may break with this. I will try to come up with a more robust script that only touches one fetcher at a time.
