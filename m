From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_11: init at 6.11
Date: Sun, 15 Sep 2024 18:18:10 +0000
Message-ID: <342117.rc1760216850@nixpkgs.nixlore.dev>
In-Reply-To: <342117.patch.4e54a5a38a40@nixpkgs.nixlore.dev>
References: <342117@nixpkgs.nixlore.dev> <342117.patch.4e54a5a38a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342117#discussion_r1760216850
X-GitHub-Login: alyssais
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

unrelated, but is there any reason we need to build perf for every kernel version?
