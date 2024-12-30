From: "Quackification" <Quackification@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: VirtualBox with kvm patch
Date: Mon, 30 Dec 2024 06:04:22 +0000
Message-ID: <369311.c2565058788@nixpkgs.nixlore.dev>
In-Reply-To: <369311@nixpkgs.nixlore.dev>
References: <369311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369311#issuecomment-2565058788
X-GitHub-Login: Quackification
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

think i found the offending code. however default.nix says that kvmPatchVersion = "20241220"
```
++ optional enableKvm (
      let
        patchVboxVersion =
          # There is no updated patch for 7.0.22 yet, but the older one still applies.
          if finalAttrs.virtualboxVersion == "7.0.22" then "7.0.20" else finalAttrs.virtualboxVersion;
      in
      fetchpatch {
        name = "virtualbox-${finalAttrs.virtualboxVersion}-kvm-dev-${finalAttrs.kvmPatchVersion}.patch";
        url = "https://github.com/cyberus-technology/virtualbox-kvm/releases/download/dev-${finalAttrs.kvmPatchVersion}/kvm-backend-${patchVboxVersion}-dev-${finalAttrs.kvmPatchVersion}.patch";
        hash = finalAttrs.kvmPatchHash;
      }
    )
```
