From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Sat, 27 Apr 2024 13:44:53 +0000
Message-ID: <305920.c2080696679@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920#issuecomment-2080696679
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mschwaig I just realized with the extended ISA support, this PR will not work, because the extended ISA support forced device binary unbundling to be done in clr [here](https://github.com/NixOS/nixpkgs/pull/298388/files#diff-27b84dc09b481d8d741a78889e4bd965217b0f6bdef0da5420c8a196903666c4R138), but support for compressed device binary unbundling must be done in comgr, so after #298388 is merged, I would have to revert this change and port extended ISA support to comgr for this PR to work.
