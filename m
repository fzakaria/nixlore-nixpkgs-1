From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: document CUDA release deprecation, removal, and default version policy
Date: Wed, 22 Nov 2023 17:39:39 +0000
Message-ID: <269246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269246
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we don't have a policy for:

1. Deprecation of CUDA releases.
2. Removal of CUDA releases.
3. When changing the default version of CUDA is acceptable.

This is a tracking issue to provide a place to discuss solutions to these problems.

Problems we've run into:

1. Default capabilities are directly influenced by the CUDA version we support.
2. No way for out-of-tree users to easily add their own modules.
    - If we were to remove support for a release of CUDA, how would an out-of-tree user handle that? They would need to either fork Nixpkgs to add their own manifests etc. or use an older copy of Nixpkgs and back port whatever changes they need -- though this approach becomes very complicated if they try to back port changes related to the CUDA modules.

@NixOS/cuda-maintainers any additional thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269246
