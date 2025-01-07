From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Tue, 07 Jan 2025 01:47:45 +0000
Message-ID: <360893.c2574236491@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2574236491
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been playing around with https://github.com/NixOS/nixpkgs/pull/367695, and I've managed to successfully run adaptivecpp on my AMD GPU (with the generic target afaict).

With the newer ROCm 6.3.1 in place (just merging the two PRs branches), all that's needed is a merged ROCm derivation with the wrapped hipcc, and telling CMake about the ROCm path.

Along the way, I've also updated to the 24.10 version.

@yboettcher Originally, the package used `darwin.apple_sdk_11_0.callPackage`, do you recall why? nixpkgs-vet was asking for the entire callPackage to be removed, which I did for now.

@tdavidcl, could you verify the updated version still plays nice with NVIDIA?

If NVIDIA works, I'd maintain that this can be merged as is. Once the ROCm update lands, this package should get working ROCm automatically. Maybe mark it as `broken = rocmSupport` until then?
Also, I'm not sure if the test suite should stay included. Thoughts?
