From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 24.4 -> 25.3
Date: Sat, 17 Feb 2024 15:59:17 +0000
Message-ID: <264902.rc1493361188@nixpkgs.nixlore.dev>
In-Reply-To: <264902.patch.bc7dc2b99d8d@nixpkgs.nixlore.dev>
References: <264902@nixpkgs.nixlore.dev> <264902.patch.bc7dc2b99d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264902#discussion_r1493361188
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

So the README says that

- the `cpp` (`.../pyext`) backend is "legacy" and advises to use the μpb backend,
- mentions that
  > While upb offers a C API, the C API & ABI are not stable. For this reason, upb is not generally offered as a C library for direct consumption, and there are no releases. https://github.com/protocolbuffers/protobuf/tree/main/upb


Did we ever have any ABI compatibility guarantees with `cpp`? I'm wondering if we could do any tricks for tensorflow like build it with the older protobuf but link the newer one, and also maybe use nixpkgs-pytools to rename its references to the old protobuf python module? (only relevant until we update tf to 2.15?)
