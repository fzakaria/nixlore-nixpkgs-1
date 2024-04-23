From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make parent dir available in fileset.fileFilter
Date: Tue, 23 Apr 2024 20:44:35 +0000
Message-ID: <306371.r2018268638@nixpkgs.nixlore.dev>
In-Reply-To: <306371@nixpkgs.nixlore.dev>
References: <306371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306371#pullrequestreview-2018268638
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR!

Unfortunately I already explored this option in https://github.com/NixOS/nixpkgs/issues/269504, where we figured that this shouldn't be done like that because it leads to poorer performance than expected. In your example, it would have to recurse throughout all `bin` directories, even though they won't be included in the result.

A more general tracking issue for this use case is https://github.com/NixOS/nixpkgs/issues/271307, for which I think this is the best way forward: https://github.com/NixOS/nixpkgs/issues/271307#issuecomment-1839940023
