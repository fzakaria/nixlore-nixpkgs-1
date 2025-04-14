From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openssh: 9.9p2 -> 10.0p2
Date: Mon, 14 Apr 2025 16:58:42 +0000
Message-ID: <397626.rc2042543635@nixpkgs.nixlore.dev>
In-Reply-To: <397626.rc2041735370@nixpkgs.nixlore.dev>
References: <397626@nixpkgs.nixlore.dev> <397626.rc2041735370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397626#discussion_r2042543635
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -36,6 +36,8 @@
>    withSecurityKey ? !stdenv.hostPlatform.isStatic,
>    withFIDO ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isMusl && withSecurityKey,
>    withPAM ? stdenv.hostPlatform.isLinux,
> +  # Attempts to mlock the entire sshd process on startup to prevent swapping.
> +  withMlock ? stdenv.hostPlatform.isLinux,
>    dsaKeysSupport ? false,

Thanks, must have somehow missed this option.
