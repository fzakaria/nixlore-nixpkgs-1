From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envoy: fix build, 1.32.0 -> 1.32.3
Date: Tue, 07 Jan 2025 08:11:50 +0000
Message-ID: <370258.c2574635632@nixpkgs.nixlore.dev>
In-Reply-To: <370258@nixpkgs.nixlore.dev>
References: <370258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370258#issuecomment-2574635632
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got superseded with posting here by @malt3. but adding this to the `buildAttrs.preConfigure` works too:
```sh
# Fix protobuf compilation with GCC 14.
substituteInPlace $bazelOut/external/com_google_protobuf/build_defs/cpp_opts.bzl \
    --replace-fail '"-Werror",' '"-Wno-error",'
```

I'm not sure whether the complexity of additional patch files or *another* substitution would be preferable here.
