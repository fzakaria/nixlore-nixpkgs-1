From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msi-ec-kmods: init at 0-unstable-2024-09-19
Date: Thu, 19 Sep 2024 17:10:23 +0000
Message-ID: <343038.rc1767279485@nixpkgs.nixlore.dev>
In-Reply-To: <343038.patch.2aa9d16122a4@nixpkgs.nixlore.dev>
References: <343038@nixpkgs.nixlore.dev> <343038.patch.2aa9d16122a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343038#discussion_r1767279485
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/msi-ec/default.nix b/pkgs/os-specific/linux/msi-ec/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  fetchFromGitHub,
> +  linuxPackages,
> +  kernel ? linuxPackages.kernel,
> +  ...
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "msi-ec-kmods";
> +  version = "0.08";

Correct me if I'm wrong here, but I didn't find any release tag in the repo or the one it's forked from.

Either way, the convention in nixpkgs is to do the following when not using a release tag:
```suggestion
  version = "unstable-2024-09-19";
```
