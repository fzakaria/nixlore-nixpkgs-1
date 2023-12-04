From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow: move asserts to broken to unbreak eval
Date: Mon, 04 Dec 2023 19:42:34 +0000
Message-ID: <272085.c1839356071@nixpkgs.nixlore.dev>
In-Reply-To: <272085@nixpkgs.nixlore.dev>
References: <272085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272085#issuecomment-1839356071
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't check but I think that `broken` would be evaluated before `cudnn` so we should be OK

Definitely; all the values are evaluated lazily and `meta.broken` should be evaluated way before anything where `cudnn` is actually used.
