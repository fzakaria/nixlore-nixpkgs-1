From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix ollama gpu acceleration
Date: Wed, 15 Jan 2025 03:56:59 +0000
Message-ID: <373924.rc1915909569@nixpkgs.nixlore.dev>
In-Reply-To: <373924.patch.6ad8f0640cdf@nixpkgs.nixlore.dev>
References: <373924@nixpkgs.nixlore.dev> <373924.patch.6ad8f0640cdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373924#discussion_r1915909569
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -199,6 +199,13 @@ goBuild {
>        make ${dist_cmd} -j $NIX_BUILD_CORES
>      '';
>  
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''

It may be a good idea to replace the condition `stdenv.hostPlatform.isLinux` with `(enableRocm || enableCuda)`.
The replacement:
1. Means what it says: if GPU acceleration is enabled, copy GPU related libraries. Currently the copying is always attempted when building on Linux, even on a default, CPU only build (which shouldn't need any GPU libraries to be copied).
2. Won't activate for CPU builds, which is (probably) good (I'm not entirely certain, though). This script was removed because build errors were encountered when the `cp` was executed without any arguments to copy (there were no libraries to copy). I think that this probably happened because the copy was executed on CPU builds, and there aren't any files to copy on CPU builds (though, strangely, that would imply that there *used to be* GPU libraries to copy on CPU builds, since this script used to work).

I'm not actually sure whether or not the CPU build *does* have any GPU libraries to copy, or whether my theory is at all accurate in the first place, so further testing is probably needed. See also my [other comment](https://github.com/NixOS/nixpkgs/pull/365718#discussion_r1897848350) on the topic.
