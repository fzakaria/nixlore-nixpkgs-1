From: "chaoticryptidz" <chaoticryptidz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inputstream-adaptive: add symlink to libcdm_aarch64_loader, remove symlink for libssd_wv
Date: Sat, 07 Sep 2024 13:43:27 +0000
Message-ID: <339580.c2335191871@nixpkgs.nixlore.dev>
In-Reply-To: <339580@nixpkgs.nixlore.dev>
References: <339580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339580#issuecomment-2335191871
X-GitHub-Login: chaoticryptidz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to only create this symlink when the host platform is arm64? I guess, we need an optional input or the like.
> 
> Did you test if widevine works on non-arm64 with this change?

check latest commits, and yes widevine still works on all other platforms, this is only needed to let it load widevine on arm64, though still needs a binary patch to the widevine library due to glibc problems, asahi's widevine installer patches this so that python script can be used for the latest widevine downloaded by inputstreamhelper, which we have also working on a nix derivation for latest patched widevine extracted from chromeos images
