From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Wed, 05 Nov 2025 14:26:42 +0000
Message-ID: <348202.rc2494755181@nixpkgs.nixlore.dev>
In-Reply-To: <348202.patch.6e786e0df365@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.patch.6e786e0df365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2494755181
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/default.nix b/pkgs/development/libraries/azure-sdk-for-cpp/default.nix

The current way of packaging makes it impossible/unfeasible to override packages inside the SDK.

Have you considered packaging each of the packages separately under `pkgs/by-name`? That would probably be easier to maintain, and each packages are spliced automatically.

If placing each packages under `azure-sdk-for-cpp` is important, we could place the whole scope under `azure-sdk-for-cpp.passthru` as `azure-sdk-for-cpp.pkgs`. This comes with two benefits comparing to current approaches:
- A scope comes with `overrideScope`, which can be used to override individual packages in the SDK.
- `azure-sdk-for-cpp` itself can be reformed with `stdenvNoCC.mkDerivation` and `buildCommand`, and reference the package set from `finalAttrs.passthru.pkgs`.

Still, the splicing of package set is much harder.
