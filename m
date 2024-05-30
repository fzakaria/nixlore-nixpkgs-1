From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: remove option for external libcxx
Date: Thu, 30 May 2024 16:06:01 +0000
Message-ID: <315286.c2140083688@nixpkgs.nixlore.dev>
In-Reply-To: <315286@nixpkgs.nixlore.dev>
References: <315286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315286#issuecomment-2140083688
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on @paparodeo's comments, I think this is probably not a good change given that we do need to accommodate binary-patched libraries and possibly applications and have them play nice linking against other parts of the nixpkgs ecosystem. I'll investigate the feasibility of a parallel stdenv that uses libcxxrt, but the answer may just be that we have to roll back the prior patch using libcxxabi for FreeBSD. Quite sad, but I think it will simplify our work down the line.
