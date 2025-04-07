From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `rev` with `tag`
Date: Mon, 07 Apr 2025 15:21:07 +0000
Message-ID: <396749.c2783711220@nixpkgs.nixlore.dev>
In-Reply-To: <396749@nixpkgs.nixlore.dev>
References: <396749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396749#issuecomment-2783711220
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Helpful command to review (finds changes that are not `-rev` => `+tag`):
`curl -s https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/396749.patch | grep -Ev '^\+\s*tag' | grep -v '^+++' | grep -vE '^diff' | grep -vE '^index' | grep -vE '@@' | grep -vE '^---' | grep -vE '^-\s*rev' | grep -vE '^\s+'`

This is not a catch-all, but helps make sure nothing fishy is going on.
