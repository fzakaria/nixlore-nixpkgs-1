From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix khelpcenter manpages
Date: Sat, 22 Mar 2025 05:44:56 +0000
Message-ID: <389602.rc2008673630@nixpkgs.nixlore.dev>
In-Reply-To: <389602.patch.513de13f422f@nixpkgs.nixlore.dev>
References: <389602@nixpkgs.nixlore.dev> <389602.patch.513de13f422f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389602#discussion_r2008673630
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/khelpcenter/default.nix b/pkgs/kde/gear/khelpcenter/default.nix
> @@ -1,14 +1,29 @@
> [...]
>  }:
>  mkKdeDerivation {
>    pname = "khelpcenter";
>  
>    extraBuildInputs = [
>      qtwebengine
>      xapian
> +    python3

Does it maybe also need `patchShebangs` to actually process the Python scripts?
