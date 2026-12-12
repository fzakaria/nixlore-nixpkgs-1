From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] connectome-workbench, mni_autoreg, n3, niftyreg, niftyseg: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 17:52:32 +0000
Message-ID: <601193.rc4899786524@nixpkgs.nixlore.dev>
In-Reply-To: <601193.patch.e9ea15b2ae85@nixpkgs.nixlore.dev>
References: <601193@nixpkgs.nixlore.dev> <601193.patch.e9ea15b2ae85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601193#discussion_r4899786524
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n3/n3/package.nix b/pkgs/by-name/n3/n3/package.nix
> @@ -39,6 +42,7 @@ stdenv.mkDerivation {
>      "-DLIBMINC_DIR=${libminc}/lib/cmake"
>      "-DEBTKS_DIR=${ebtks}/lib/"
>      "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
> +    "-DPERL_EXECUTABLE=${lib.getExe perlPackages.perl}"

(note: a couple perl programs in `n3` are broken due to issues locating some MNI-Perllib files or similar, but they were previously broken before this change as well)
