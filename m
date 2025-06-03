From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix version in about page
Date: Tue, 03 Jun 2025 20:26:40 +0000
Message-ID: <411803.c2937085478@nixpkgs.nixlore.dev>
In-Reply-To: <411803@nixpkgs.nixlore.dev>
References: <411803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411803#issuecomment-2937085478
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh no, this broke already 🙈 Sorry!
> 
> [hydra.nixos.org/build/299121462/nixlog/5](https://hydra.nixos.org/build/299121462/nixlog/5)
> 
> Seems jq and sponge aren't available in the patch phase anymore. What's the correct way to fix this?

This is still an issue on master (and soon unstable)

The combination of this PR and #412925 caused it somehow (fails on 01d0f710afc6f2e3739d10e0731ad93056d60540 but works one commit prior on 83ae70ea0415026d51d4a12bb82c962a2eaab5b0)

I have no idea how can it not find `jq` and `sponge` when they are in `nativeBuildInputs`, and the first bad commit didn't touch that at all
