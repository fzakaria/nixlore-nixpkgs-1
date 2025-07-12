From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getExe, writeTextFile, makeScriptWriter: allow `lib.getExe` to return the store path of bare scripts
Date: Sat, 12 Jul 2025 11:51:16 +0000
Message-ID: <424558.c3065123260@nixpkgs.nixlore.dev>
In-Reply-To: <424558@nixpkgs.nixlore.dev>
References: <424558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424558#issuecomment-3065123260
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that "run the thing" is a meaningful operation. That's exactly what I meant by type confusion. If something is intended to be consumed as a program - if treating it as a fungible package with a main program is desired - then it should not be a bare store path. Those should only be used online as an implementation detail - e.g. passing a script path directly to an interpreter.

Packages with standard outputs containing files organized in a standard manner with standard metadata is precisely the API surface we have to make interchangeable derivations that work with `environment.systemPackages`, `lib.getExe`, `nativeBuildInputs`, and so on. Raw store paths have never worked with these interfaces, which is why they should usually not be used at all. The move from `pname` to `meta.mainProgram` has been about strengthening this explicit structure - that turns a *derivation* into a *package* - over unreliably inferring it.
