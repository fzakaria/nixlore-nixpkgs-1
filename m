From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] archi: 5.2.0 -> 5.3.0
Date: Mon, 06 May 2024 20:33:33 +0000
Message-ID: <302814.c2096858885@nixpkgs.nixlore.dev>
In-Reply-To: <302814@nixpkgs.nixlore.dev>
References: <302814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302814#issuecomment-2096858885
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the associated nixos test on x86_64-linux is timing out, any ideas?

Yes, tesseract seems to be unable to parse the welcome text, checkout https://github.com/NixOS/nixpkgs/issues/302965 for more information (it seems to be a race condition).

While the OCR check would be nice to have for this package, it's not strictly necessary. I documented the findings of my debugging session in the ticket. If this effects multiple packages (or a broader user base) it can be used as a reference, and we'll probably have to refactor/rebuild the OCR testing mechanics of nixpkgs. 
While I could have "fixed" it unintrusively the fix would have had a negative performance impact on the CI (and would have been a hack) - IMO not worth it, for this package.

Thus, for now I replaced the OCR check with a sleep instruction - this way we can at least check the screenshot manually.
