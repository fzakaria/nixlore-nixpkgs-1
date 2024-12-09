From: "illuhad" <illuhad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Mon, 09 Dec 2024 16:55:53 +0000
Message-ID: <360893.c2528724251@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2528724251
X-GitHub-Login: illuhad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running the simple example from the gist above for example, Linking: oclc_abi_version_500_lib.bc shows up in the COMGR debug, but not in the acpp debug, and *_isa_* doesn't show up at all.

Strange. But I see `*_isa_*` in your comgr logs (and I'm not seeing any linking output from AdaptiveCpp?).

>  It talks about linking oclc_abi_version_500_lib.bc, but the acpp debug talks about version 400.

A mismatch of oclc ABI bitcode libraries should not happen and can lead to incorrect execution of kernels, but IMO should not lead to a JIT failure. I'm not sure what's going on. The `AMD_COMGR_SAVE_TEMPS=1` should cause the comgr temporary files to be kept (perhaps somewhere in `/tmp`). If we can find the final generated bitcode there, that could help finding out more.

It's also possible that `hipRTC` has a problem at the linking stage, e.g. if there's an issue with `lld`. But that would be an issue within ROCm. You could check with a basic example whether hipRTC works, e.g. https://github.com/ROCm/rocm-examples/tree/develop/HIP-Basic/runtime_compilation/
