From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Sat, 30 Mar 2024 15:48:29 +0000
Message-ID: <299618.c2028153124@nixpkgs.nixlore.dev>
In-Reply-To: <299618@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#issuecomment-2028153124
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a way to tell dub to respect $NIX_BUILD_CORES ?

there is `--build-mode=singleFile --parallel` which will separate the workload onto multiple cores, however we can't specify the exact number of cores.

Edit: after testing, it doesn't really make a difference, or just makes it worse (at least for me). If people really want to use this, they can just use `dubFlags`
