From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Fri, 19 Apr 2024 03:58:13 +0000
Message-ID: <305146.c2065708115@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2065708115
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for maintenance: Would it perhaps be possible to bundle older versions of LLVM into a legacy derivation that is "maintained" (or rather not maintained very much) separately from the primary derivation for modern LLVM? Or simply keep the separate files for the old versions that we currently have and only integrate modern versions into the new generic derivation

Alternatively, we could add a warning saying that the LLVM version is deprecated. Once every package is moved away from that version, we can remove it.

> I don't know how maintenance-intensive the old versions are though. Do they require frequent maintenance or could you just declare them as legacy and not improve them in any way other than critical bug fixes? (How often would those be necessary?)

They do not require much. However after the commonification PR's, every subpackage gets a common Nix file. This means there's a lot of version checks. If we're able to deprecate certain versions then we can remove those specific version checks. This would be less evaluation and less code to manage overall. My concern is unnecessary rebuilds and ending up with Nix files that have a ton of version checks.
