From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfm: use upstream patch, use `finalAttrs` pattern and remove `with lib;`
Date: Mon, 06 Jan 2025 23:00:04 +0000
Message-ID: <371519.c2574076336@nixpkgs.nixlore.dev>
In-Reply-To: <371519@nixpkgs.nixlore.dev>
References: <371519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371519#issuecomment-2574076336
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, I prefer patches as the way of resolving issues for the reasons Emily mentions.

However, in this case introducing four patch files for trivial casts felt to me like too much of an overhead.

She is right that flags are easily missed during updates but I did not think that was that serious here:

- `-Wno-error` is just a no-op when the error is not present.
- Since we use specific error name, I would not expect more instances to occur without updating the package.
  - This will not happen when the upstream is dead.

I have only later discovered that the Git repo is active again. This being the case, the concern about forgetting to remove the flag becomes more relevant. I agree that `fetchpatch`ing then becomes preferable solution.
