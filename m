From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cross compilation onnxruntime
Date: Tue, 11 Jun 2024 22:45:09 +0000
Message-ID: <306042.c2161722231@nixpkgs.nixlore.dev>
In-Reply-To: <306042@nixpkgs.nixlore.dev>
References: <306042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306042#issuecomment-2161722231
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One initial thought, would be to add an additional `dev` output, which then should get picked up by the default build to add them as a `NIX_CLFAGS_COMPILE`, and then the headers should at least be available. Linking of pre-built artifacts is bit trickery (e.g. `libnumpy.so` if it exists).
