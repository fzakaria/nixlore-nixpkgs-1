From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Wed, 22 Jan 2025 08:44:37 +0000
Message-ID: <294622.rc1924922920@nixpkgs.nixlore.dev>
In-Reply-To: <294622.rc1924842357@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.rc1924842357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1924922920
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  installShellFiles,
> +  motif,
> +  openssl,
> +  groff,
> +  xorg,
> +}:
> +
> +gcc13Stdenv.mkDerivation rec {

Simple, that fix is not in the released version 4.2.0 https://github.com/XEphem/XEphem/commit/30e14f685ede015fcd8985cd83ee6510f93f0073

Add `patches = [ (fetchpatch { url = "https://github.com/XEphem/XEphem/commit/30e14f685ede015fcd8985cd83ee6510f93f0073.patch"; hash = ""; }) ]`. (Build and copy the hash you get.)
