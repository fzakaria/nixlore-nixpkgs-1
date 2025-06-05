From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: native messaging hosts stopped working in 138
Date: Thu, 05 Jun 2025 21:57:20 +0000
Message-ID: <414205.c2946468224@nixpkgs.nixlore.dev>
In-Reply-To: <414205@nixpkgs.nixlore.dev>
References: <414205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414205#issuecomment-2946468224
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, I saw this suggestion floating around on a few other tickets like the home-manager one. Of course it's a perfectly good workaround. I filed this issue so we can fix it properly in nixpkgs.

From what I can see, the `MOZ_SYSTEM` patch was always the "proper" way this was intended to work, writing symlinks into user's homedir is just a fallback for the pre-built firefox packages that do not have the `MOZ_SYSTEM` patch. But the librewolf package should ideally be using `MOZ_SYSTEM` as well.
