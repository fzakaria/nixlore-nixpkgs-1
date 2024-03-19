From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Tue, 19 Mar 2024 20:09:52 +0000
Message-ID: <264126.c2008042328@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2008042328
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I finally came back to this. There are several more changes that have to be made due to `stdenv` updating to Clang 16, which promotes a few warnings into errors and compiles with C++17 by default (at least I'm pretty sure it's the default...)

I initially tried compiling with C++14, but that's frankly a band-aid fix; the only packages I still need to fix are Giac and Sage itself (https://github.com/sagemath/sage/issues/36840).

A few notes:
- d364c83: What's the policy for deletion of packages? As far as I can tell Sage is the only user of FlintQS, but presumably we need to deprecate it instead of deleting it outright.
- 8d1b4242327ce5be15e9207aab4908b8eddb1e1f: This is somewhat inelegant, but I see no better way to get the job done (I suppose I could just upstream the line ending change...)
- cfaf402: I'm going to revert this and bump Giac to 1.9.0-93 and fix any other errors.
- 08988c0: For future reference: Is there any issue fetching patches from PRs? Unsure if these have the same permalink guarantees as commits
- 6b05225: The `src` tarball is *not* the same as the Git repo, so I had to modify a patch slightly.

Also: I still don't know how to fix the `ld: warning: directory not found for option '-L/nix/store/...` warnings. Any idea where linker flags are set besides `buildInputs`?
