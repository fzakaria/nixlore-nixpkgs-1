From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.mne: 1.9.0 -> 1.9.0-unstable-2025-05-01, unbreak
Date: Mon, 05 May 2025 20:54:52 +0000
Message-ID: <403725.rc2074187936@nixpkgs.nixlore.dev>
In-Reply-To: <403725.rc2073572971@nixpkgs.nixlore.dev>
References: <403725@nixpkgs.nixlore.dev> <403725.rc2073572971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403725#discussion_r2074187936
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mne/default.nix b/pkgs/development/python-modules/mne/default.nix
> @@ -18,26 +18,38 @@
> [...]
>  
>  buildPythonPackage rec {
> -  pname = "mne-python";
> -  version = "1.9.0";
> +  pname = "mne";
> +  # https://github.com/mne-tools/mne-python/pull/13049 is required to build, it does not apply if fetchpatch'ed
> +  stableVersion = "1.9.0";
> +  version = "1.9.0-unstable-2025-05-01";

i think that might break the find-replace logic of nix-update
