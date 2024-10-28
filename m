From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Mon, 28 Oct 2024 17:42:09 +0000
Message-ID: <351734.c2442232374@nixpkgs.nixlore.dev>
In-Reply-To: <351734@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#issuecomment-2442232374
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pypaBuildFlags` could be tested with `pillow-jpls`. This should fail with structuredAttrs on master/staging, if I'm not mistaken, but pass with structuredAttrs in this PR.

`pillow-jpls` has a strange `pypaBuildFlags` specification containing single quotes, which seems to expect Bash expansion before execution. However, `pypaBuildHook` does not evaluate the constructed command before execution like `pytestCheckHook` does. I wonder if `pillow-jpls` would ever build the way the package author expects.

Cc: @bcdarwin (`python3Packages.pillow-jpls` maintainer)
