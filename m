From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] testers.hasPkgConfigModules: add optional version check
Date: Mon, 29 Apr 2024 15:33:13 +0000
Message-ID: <307770.c2083050911@nixpkgs.nixlore.dev>
In-Reply-To: <307770@nixpkgs.nixlore.dev>
References: <307770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307770#issuecomment-2083050911
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd be fine to put the check in the existing function - sort of; does need a rename then, but that's all.
They're both about `pkg-config`, both check a package, and both checks run in the same environment (e.g. `buildInputs`).

Usually, small functions are good, but derivations do have some overhead, such as extra substituter queries, so I try to factor  that in to my decisions, although I'm probably not very consistent about that anyway. Just my two cents.
