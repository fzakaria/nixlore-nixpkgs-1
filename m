From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.qtmir: Increase Mir startup timeout to fix VM tests on weaker hardware
Date: Mon, 27 Jan 2025 20:13:33 +0000
Message-ID: <377247.c2616794818@nixpkgs.nixlore.dev>
In-Reply-To: <377247@nixpkgs.nixlore.dev>
References: <377247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377247#issuecomment-2616794818
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The session in one of the tests got into a crash loop because the VM didn't manage to start up Mir within the 1 minute timeout, which is already a x6 increase of the normal timeout duration upstream expects this to take. OCR speed on the initial desktop screen also got reduced by alot recently, so I suspect the whole test might just time out anyway, even if we increased the timeout on Mir startup until it worked.

I'm tempted to just ignore aarch64 OfBorg for VM test results at this point and merge whatever timeout bump is necessary for my underpowered ARM laptop to complete them, because aarch64 OfBorg is clearly just not capable of running them at a reasonable speed.…
