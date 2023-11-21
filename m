From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 21 Nov 2023 21:39:56 +0000
Message-ID: <268378.c1821735265@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-1821735265
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

me and @rnhmjoj weren't able to verify this works with hardware acceleration. We don't have nvidia hardware to test this on, and we could not get AMD acceleration via rocm to work.

The closest we got to get it to work was to use `torchWithRocm` and override the derivation of all comfyui dependencies that depend on torch to use `torchWithRocm`, which triggered many recompilations, at least one of which fails.

However the new package and service work fine with the base `torch` package and the `--cpu` flag, so I think it's valuable to merge it as is.

EDIT: I found some relevant work (https://github.com/NixOS/nixpkgs/issues/268919 https://github.com/NixOS/nixpkgs/issues/268736 https://github.com/NixOS/nixpkgs/pull/268746) so I will give another shot to running this package on `torchWithRocm` once the area has stabilized
