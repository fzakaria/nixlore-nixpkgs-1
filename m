From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-bin: don't wrap inside libexec
Date: Tue, 04 Mar 2025 18:11:09 +0000
Message-ID: <386808.c2698503662@nixpkgs.nixlore.dev>
In-Reply-To: <386808@nixpkgs.nixlore.dev>
References: <386808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386808#issuecomment-2698503662
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what is worth, `chrome-sandbox` is mostly deprecated, and it's SUID requirement does not work with the way `electron` is wrapped in nixpkgs since ever anyway.

The lack of reports regarding sandboxing when using `electron` also makes me believe we can finally drop `security.chromiumSuidSandbox.enable` and the surrounding logic in `chromium`. But I digress.

`chrome-crashpad-handler` on the other hand should work just fine without being wrapped.

So the change is probably fine and is a step in the right direction to make `electron-bin` behave more like `electron-source`.

But please follow our contributing guidelines, specifically <https://github.com/NixOS/nixpkgs/blob/4f8cf457154521f90d60ed0b785774a728842875/CONTRIBUTING.md#writing-good-commit-messages>, and put your motivation and description of your change not just in the initial PR comment but in your commit message as well.
Especially as committer.

Thanks.
