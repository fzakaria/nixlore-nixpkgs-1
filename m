From: "illuhad" <illuhad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Thu, 12 Dec 2024 23:08:27 +0000
Message-ID: <360893.c2540187398@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2540187398
X-GitHub-Login: illuhad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @illuhad Interesting that the it says amdhsa.target:   amdgcn-amd-amdhsa--gfx700, considering I'm on gfx1030, is that normal?

Are referring to the godbolt link? I don't think this is cause for concern. When a target architecture is not provided, clang/LLVM falls back to the oldest AMD GPU it knows, which presumably is gfx700.
I haven't added any flags in that godbolt link to request compilation for a specific GPU architecture, so that's probably why we get default behavior.
I think the exact instructions in the assembly are not particularly interesting, the point is rather *that* the LLVM IR compiles, and *that* some function calls remain unresolved in the assembly.
