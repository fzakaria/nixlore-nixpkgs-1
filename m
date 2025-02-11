From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Tue, 11 Feb 2025 10:35:42 +0000
Message-ID: <379768.c2650408369@nixpkgs.nixlore.dev>
In-Reply-To: <379768@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#issuecomment-2650408369
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq thanks! Would I be correct in assuming that you've rebased this PR on top of [58edd1e (264446)](https://hydra.nix-community.org/eval/264446) before running it?

Unfortunately, it's a bit hard to verify whether the eval errors decreased as expected since the `Evaluation Errors` tab for individual runs is still broken on Hydra (and I've unfortunately missed the short window of time when this was the latest run, and you could see the Evaluation Errors on the main jobset page).

Also, the `cudaPackages.cudaPackages.x -> cudaPackages.x` rename makes it slightly inconvenient to verify that the build results are unaffected, but you can kind of infer that they are unaffected based on the package count decreasing by one (due to the removal of the duplicated `python3Packages.pytorch.x86_64-linux` in favor of the still succeeding `python3Packages.torch.x86_64-linux`).
