From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Sun, 28 Jul 2024 10:22:24 +0000
Message-ID: <318226.c2254464042@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2254464042
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks wrong to me. cmake nor pkg-config should be in propogatedBuildInputs. and i don't feel like they should be propogated at all. do include files propogate a c compiler?

Very implicit, but it could be to propagate the cmake and pkg-config hooks... (we do something like that with cuda which I'm very sorry about). What's wrong is that there's no comment above propagatedBuildInputs. We should inspect the git-blame to find out why it's there

> extra-cmake-modules is in nativeBuildInputs from what i've seen,

We could also put ecm in buildInputs and cmake/pkg-config in propagatedNativeBuildInputs or maybe depsBuildBuildPropagated to the exact same effect (I always forget if there are any constants added to the offsets)

But I agree that propagating cmake/pkg-config from ECM is weird.
