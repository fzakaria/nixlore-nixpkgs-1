From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt-build-tools: fix invalid setup-hook
Date: Sun, 15 Sep 2024 03:24:10 +0000
Message-ID: <341934.c2351332686@nixpkgs.nixlore.dev>
In-Reply-To: <341934@nixpkgs.nixlore.dev>
References: <341934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341934#issuecomment-2351332686
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrshmllow noted to me that stdenv's runHook description seems to imply that it look for <name>Hook and <name>Hooks, which would perfectly explain the uses of `postHook{,s}` everywhere. I believe this should definitely documented because this is a really confusing thing.

see: https://github.com/NixOS/nixpkgs/blob/d046abc67736e6f5bc86f796f9fdb4a40a98bf68/pkgs/stdenv/generic/setup.sh#L165

That being said, given that there is in fact no real bug here, I'm open to closing without merge, since there isn't an issue in this at all.
