From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3Packages.simplekv: Improperly adds pytestCheckHook to dependencies
Date: Fri, 14 Feb 2025 15:28:41 +0000
Message-ID: <382050.c2659626367@nixpkgs.nixlore.dev>
In-Reply-To: <382050@nixpkgs.nixlore.dev>
References: <382050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382050#issuecomment-2659626367
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is a bit more subtle than that. The usage of dependencies is fine for everything EXCEPT pytestCheckHook. I dont really care for dependencies as a attr name here, as it is different from other derivations and confuses some subtle distinctions between dependency kind as shown off in this derivation, but it does work to simplify the packaging of new stuff for new contributors, so I'm not 100% sure what to take away from the whole thing. 

I think we should simply move pytestCheckHook to nativeCheckInputs and leave the rest of the referenced commit as is.
