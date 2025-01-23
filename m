From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: pass check-related args whenever specified
Date: Thu, 23 Jan 2025 14:47:12 +0000
Message-ID: <376060.c2610006131@nixpkgs.nixlore.dev>
In-Reply-To: <376060@nixpkgs.nixlore.dev>
References: <376060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376060#issuecomment-2610006131
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand this as we add such guards as a shorthand to "move" the attributes to passthru.tests so we could write, e.g., passthru.tests.check = self.overridePythonAttrs { doCheck = true; }; without having to manually place all the check-related attributes under the definition of passthru.tests.check. Is that correct?

Yes, absolutely.

> If so, why do people not just define the check-related attributes under the package test definition (e.g., the passthru.tests.check above)?

I guess they didn't think to guard the flags, because it was also a known hack to avoid circular imports.
I introduced this guard to avoid `checkArgs`, an attribute proposed in #272177, but I think it is a good idea to define flags in passthru.tests.
