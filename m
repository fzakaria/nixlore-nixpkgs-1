From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg24: add freepg patches
Date: Sun, 05 Jan 2025 17:52:40 +0000
Message-ID: <368275.rc1903314379@nixpkgs.nixlore.dev>
In-Reply-To: <368275.patch.0d7cdd823a3e@nixpkgs.nixlore.dev>
References: <368275@nixpkgs.nixlore.dev> <368275.patch.0d7cdd823a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368275#discussion_r1903314379
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
> @@ -68,15 +69,30 @@ stdenv.mkDerivation rec {
> [...]
> -    # Patch for DoS vuln from https://seclists.org/oss-sec/2022/q3/27
> -    ./v3-0001-Disallow-compressed-signatures-and-certificates.patch
> -  ];
> +  freepgPatches = fetchFromGitLab {
> +    domain = "gitlab.com";
> +    owner = "freepg";
> +    repo = "gnupg";
> +    rev = "541772915dc4ec832c37f85bc629a22051f0e8f7";

Upstream have tags corresponding to GnuPG releases; it would be nice if we could convince them to also tag the branch with the patch files in them in future. Or we could just source directly from their patched tags.
