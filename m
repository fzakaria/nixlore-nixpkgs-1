From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage: make dependency injection possible
Date: Thu, 15 Feb 2024 14:40:00 +0000
Message-ID: <289015.c1946231149@nixpkgs.nixlore.dev>
In-Reply-To: <289015@nixpkgs.nixlore.dev>
References: <289015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289015#issuecomment-1946231149
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly related: bazel includes a `--override_repository` flag that allows one to override the vendoring of third party code (eg pulled in via `http_archive`, `local_repository`, etc). This could be a nice alternative to some otherwise pretty hairy patching. A notable caveat being that this requires the source, not build artifacts, meaning that although we could abstract the XLA source out of both the JAX and TF builds, we would repeat the XLA build twice as a constituent of both the JAX and TF builds.

The other issue being that I have yet to get it to work successfully in jaxlib :P
