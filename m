From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.tensorflow: use tensorflow-bin by default
Date: Wed, 09 Oct 2024 21:28:37 +0000
Message-ID: <345658.c2403460575@nixpkgs.nixlore.dev>
In-Reply-To: <345658@nixpkgs.nixlore.dev>
References: <345658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345658#issuecomment-2403460575
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> be confusing and bad for python3Packages.tensorflow to not be the binary package we actually use.

It's a valid point, but this already happens in many places, e.g. with `{ cudaPackages = cudaPackages_XX`; } or `{ protobuf = protobuf_YY; }` at `callPackage` sites. This will keep happening too on and off, so I'd rather we had addressed these cases in a structured way. Stable signatures for lambdas (e.g. overrides' formal arguments always having the unversioned form, `protobuf` rather than `protobuf_YY`), on the other hand, are attainable so why not take the benefit.

Side note: if we introduced an `allowProvenancePredicate` we'd be less confused about which tensorflow is being consumed where
