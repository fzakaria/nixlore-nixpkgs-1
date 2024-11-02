From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: don't depend on setup hooks' bash eval
Date: Sat, 02 Nov 2024 12:26:56 +0000
Message-ID: <352976.c2452974915@nixpkgs.nixlore.dev>
In-Reply-To: <352976@nixpkgs.nixlore.dev>
References: <352976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352976#issuecomment-2452974915
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see `pytestFlagsArray` mentioned and approve without looking xD

On a serious note, my opinion is we should not be changing the semantics of such an old variable, we need a new name, and maybe we deprecate the old with a warning.

I'm slightly concerned that with this and with the previous `__structuredAttrs`-related changes we're walking into the territory we might accidentally make composing expressions from different nixpkgs releases impossible. To my knowledge, we don't even use any versioning for the setup-hook system?
