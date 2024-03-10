From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] llvmPackages_{12,13,14,15,16,17,git}.{libcxx,libcxxabi}: merge libcxxabi into libcxx
Date: Sun, 10 Mar 2024 23:36:43 +0000
Message-ID: <292043.c1987412715@nixpkgs.nixlore.dev>
In-Reply-To: <292043@nixpkgs.nixlore.dev>
References: <292043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292043#issuecomment-1987412715
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fail to build two things:
> 
> Swift: `/nix/store/hvgn3grhm6bdiqgm1c9gzb4a50mm67mp-swift-5.8.drv`

> `dump_syms`: `/nix/store/k2002kksq0fnc4d08p6xc7jm0jbpm8hz-dump_syms-2.3.0.drv`

> 
> I also failed to build `pixman` due to three tests timing out (I think unrelated), `p11-kit` due to two tests timing out (I think unrelated), and `/nix/store/qa4n32dixlp8zbwpha2lhwn7a756nmj4-python3.11-Django-4.2.11.drv` due to a bad patch (definitely unrelated).

thanks for running this! I have not seen the pixman failure but the others are expected as they appeared when i rebased against staging friday. p11-kit -- 2 checks timeout on for me both on master and this change (not sure how it passes on hydra) so i have just disabled the check for my tests. i haven't seen pixman fail but it is a c library with no dependencies except for LibSystem so seems unrelated. 

so this looks like a success to me. thanks again, finding the failure in the bootstrap-tools was quite helpful. that bug looks fixed in 2021 but the bootstrap-tools tarball never updated. i'm going to update the bootstrap-tools once this change merges.
