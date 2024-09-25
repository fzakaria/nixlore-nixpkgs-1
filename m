From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_11: init at 6.11
Date: Wed, 25 Sep 2024 06:41:34 +0000
Message-ID: <342117.rc1774593688@nixpkgs.nixlore.dev>
In-Reply-To: <342117.rc1760216850@nixpkgs.nixlore.dev>
References: <342117@nixpkgs.nixlore.dev> <342117.rc1760216850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342117#discussion_r1774593688
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
> @@ -63,7 +63,7 @@ stdenv.mkDerivation {
>  
>    # Fix 6.10.0 holding pkg-config completely wrong.
>    # Patches from perf-tools-next, should be in 6.11 or hopefully backported.
> -  patches = lib.optionals (lib.versionAtLeast kernel.version "6.10") [
> +  patches = lib.optionals (lib.versions.majorMinor kernel.version == "6.10") [

Yes it does, I have it built right now on my system.
