From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenJDK/OpenJFX updates
Date: Thu, 24 Oct 2024 22:01:04 +0000
Message-ID: <351025.rc1815742696@nixpkgs.nixlore.dev>
In-Reply-To: <351025.rc1815717689@nixpkgs.nixlore.dev>
References: <351025@nixpkgs.nixlore.dev> <351025.rc1815717689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351025#discussion_r1815742696
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
> @@ -69,25 +69,17 @@ stdenv.mkDerivation {
> [...]
> -        (fetchpatch2 {
> -          url = "https://github.com/openjdk/jfx23u/commit/aba60fda1c82f00e8e685107592305c403a31287.patch?full_index=1";
> -          hash = "sha256-+aRhTwi4VQthAq1SH1jxPl0mTosNMKoTY52jm+jiKso=";
> -        })
> -      ]
> -    else if atLeast21 then
> +  patches = lib.optionals (!atLeast23) (
> +    if atLeast21 then

Yeah, I’m still going back and forth on how to represent these multi‐versioned patches in these derivations. I have a prototype scheme that takes some inspiration from LLVM. The alternatives here would be `if featureVersion == "21" then … else if featureVersion == "17" then … else [ ]` or ` if atLeast21 && !atLeast23 then … else if atLeast17 then … else [ ]`, both of which are sort of awkward in their own ways. I’ll see if I can’t make it nicer for 25.05.
