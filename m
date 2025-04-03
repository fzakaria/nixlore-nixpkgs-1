From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyan: ensure reproducible builds by disabling ad-hoc codesigning
Date: Thu, 03 Apr 2025 23:50:46 +0000
Message-ID: <395875.c2777229583@nixpkgs.nixlore.dev>
In-Reply-To: <395875@nixpkgs.nixlore.dev>
References: <395875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395875#issuecomment-2777229583
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ad‐hoc code signing is required for all binaries on Apple Silicon, and is based on a deterministic hash. So I’m wondering how this solves a reproducibility bug, and if the program even still works afterwards?

@emilazy Thank you for your feedback! You're absolutely right - I've tested the binary with `-no_adhoc_codesign` on Apple Silicon and found it doesn't run, as you suspected.
My assumption was that the `adhoc_codesign` was introducing non-determinism because when I disabled it, the diffoscope comparison stopped showing differences. I apologize for not understanding the implications, I'm still learning about Nix packaging and reproducible builds. 

Do you have any insights on what might be causing these differences in the signature between builds? Could there be some other factor in the build environment affecting the signing process that I should be addressing instead?
