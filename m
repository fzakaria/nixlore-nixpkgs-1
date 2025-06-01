From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: build with netgen enabled (fixes #382847)
Date: Sun, 01 Jun 2025 15:53:13 +0000
Message-ID: <408577.c2927449660@nixpkgs.nixlore.dev>
In-Reply-To: <408577@nixpkgs.nixlore.dev>
References: <408577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408577#issuecomment-2927449660
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Curiously, in my own testing I'm seeing a segfault at the same spot now (I could swear I wasn't initially, but I might be mis-remembering getting it to work on a non-nix install...), but I don't see any attempts to access `/tmp*` in my strace, @LordGrimmauld . What I do get as a stack trace that localizes the segfault to:
>
> ```
> #0  /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x41470) [0x7f051ba41470]
> #1  0x7f040b93c323 in netgen::OCCGeometry::GetEdge(TopoDS_Shape const&) const from /nix/store/ggzwxvx2vmrd1ax1x9iymna9k7jwj5mw-netgen-6.2.2501/lib/libnglib.so+0x23
> #2  0x7f040b932496 in netgen::OCCSetLocalMeshSize(netgen::OCCGeometry const&, netgen::Mesh&, netgen::MeshingParameters const&, netgen::OCCParameters const&) from /nix/store/ggzwxvx2vmrd1ax1x9iymna9k7jwj5mw-netgen-6.2.2501/lib/libnglib.so+0xc26
> #3  0x7f040b80b84d in netgen::NetgenGeometry::GenerateMesh(std::shared_ptr<netgen::Mesh>&, netgen::MeshingParameters&) from /nix/store/ggzwxvx2vmrd1ax1x9iymna9k7jwj5mw-netgen-6.2.2501/lib/libnglib.so+0x63d
> #4  0x7f04bf55be87 in netgen::OCCGenerateMesh(netgen::OCCGeometry&, std::shared_ptr<netgen::Mesh>&, netgen::MeshingParameters&) from /nix/store/ipvcprybfap6c1yarffqm8dhq7hmbyv6-freecad-1.0.0/lib/libNETGENPlugin.so+0x27
> ...
> ```
>
> are you seeing a different stack trace, @LordGrimmauld, or were you not able to get debug symbols to get this in the first place (that is, I'm trying to figure out if segfault is separate from the `/tmp...` problem, or if this is somehow a problem in my local runtime/testing setup)

its the same stack trace. And while i initially suspected the version comparison for smesh was broken (comparing strings against bitshifted numbers), fixing that also did not help. At which point i gave up.
