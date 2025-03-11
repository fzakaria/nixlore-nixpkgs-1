From: "dshatz" <dshatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: fix browser biometrics
Date: Tue, 11 Mar 2025 19:00:35 +0000
Message-ID: <374068.c2715419533@nixpkgs.nixlore.dev>
In-Reply-To: <374068@nixpkgs.nixlore.dev>
References: <374068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374068#issuecomment-2715419533
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also tested this and fingerprint unlock is working.

Instructions on how to test for those who use `flake.nix`.

**flake.nix**:
```nix
{
  inputs = {
    nixpkgs-bitwarden.url = "github:nixos/nixpkgs/6fd0382c80e18f0883709fb5a6bf9f40bc671a62";
    ...
  }
}
```

**configuration.nix**:
```nix
system.environmentPackages = [
  inputs.nixpkgs-bitwarden.legacyPackages.x86_64-linux.bitwarden-desktop
];
```
