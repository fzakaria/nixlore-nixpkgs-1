From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: apply patch for CVE-2023-45866
Date: Thu, 07 Dec 2023 12:50:35 +0000
Message-ID: <272672.rc1418916961@nixpkgs.nixlore.dev>
In-Reply-To: <272672.patch.7d7f66dfba9f@nixpkgs.nixlore.dev>
References: <272672@nixpkgs.nixlore.dev> <272672.patch.7d7f66dfba9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272672#discussion_r1418916961
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -42,6 +42,11 @@ in stdenv.mkDerivation rec {
>        url = "https://github.com/bluez/bluez/commit/3a9c637010f8dc1ba3e8382abe01065761d4f5bb.patch";
>        hash = "sha256-UUmYMHnxYrw663nEEC2mv3zj5e0omkLNejmmPUtgS3c=";
>      })
> +    # CVE-2023-45866 / https://github.com/skysafe/reblog/tree/main/cve-2023-45866
> +    (fetchpatch {
> +      url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/patch/profiles/input?id=25a471a83e02e1effb15d5a488b3f0085eaeb675";
> +      sha256 = "sha256-IuPQ18yN0EO/PkqdT/JETyOxdZCKewBiDjGN4CG2GLo=";

```suggestion
			name = "CVE-2023-45866.patch";
      url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/patch/profiles/input?id=25a471a83e02e1effb15d5a488b3f0085eaeb675";
      hash = "sha256-IuPQ18yN0EO/PkqdT/JETyOxdZCKewBiDjGN4CG2GLo=";
```
