From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.protobuf5: 5.27.2 -> 5.28.0
Date: Thu, 29 Aug 2024 11:31:43 +0000
Message-ID: <338157.c2317385740@nixpkgs.nixlore.dev>
In-Reply-To: <338157@nixpkgs.nixlore.dev>
References: <338157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338157#issuecomment-2317385740
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> protobuf 4 used the source code from the protobuf package. With protobuf 5 this is no longer possible, so taking the version from it is not really necessary. See [protocolbuffers/protobuf@5722aef](https://github.com/protocolbuffers/protobuf/commit/5722aeffcad72e9a335a3ec7985858dfa31477be) for details

I am well aware of this as @SomeoneSerge and I have spent a few hours fighting to build newer versions of the protobuf python package from source despite them removing `setup.py`.
Unfortunately, bazel eventually won the fight and we silently gave up on this.

I am happy that you went with adding the pypi version as at least, we have it now.



> taking the version from it is not really necessary.

Sure, this is not strictly needed now, but I would prefer to hard-code the sync whether than to rely on a comment.
Though, I can also add a comment to warn about updating the hash of the python derivation.
