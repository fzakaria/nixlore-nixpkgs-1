From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 31 Mar 2025 19:55:19 +0000
Message-ID: <393359.c2767254988@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2767254988
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy Yes, and that's ok, because treating the overriding interfaces like `.overrideAttrs` as stable would guarantee ossification. I don't think they should ever be considered part of the public API of Nixpkgs except in `mkDerivation` itself.

The new packaging at least has a few explicit methods that we can keep supporting.

In my opinion:
If you care about overrides not breaking, you're trying to fix the workaround, not the problem. The problem we have in Nixpkgs is a lack of intentional interfaces because of a lack of encapsulation. If you have overrides using the arbitrarily broad methods (`.override`, `.overrideAttrs`, overlays), you're basically a maintainer in disguise, who isn't upstreaming their work. That's ok, but it doesn't come with any guarantees.
