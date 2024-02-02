From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move Ada packages into own namespace
Date: Fri, 02 Feb 2024 10:44:52 +0000
Message-ID: <283123.c1923545469@nixpkgs.nixlore.dev>
In-Reply-To: <283123@nixpkgs.nixlore.dev>
References: <283123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283123#issuecomment-1923545469
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heijligen I'll try to do so soon! After an initial look I'd prefer if `lib.makeScopeWithSplicing` would be used. `newScope` isn't a huge issue because we can't really build a functioning Ada cross-compiler, however it would be good if `gprbuild` which can also be used for other languages would splice correctly when used in a cross situation. Or was there a specific problem that made you choose `newScope`?

The advantage is also that we don't have to break any interfaces if we manage to get cross to work.
