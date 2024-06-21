From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krun: init at 0-unstable-2024-06-18
Date: Fri, 21 Jun 2024 15:44:35 +0000
Message-ID: <321359.rc1649138288@nixpkgs.nixlore.dev>
In-Reply-To: <321359.rc1649126108@nixpkgs.nixlore.dev>
References: <321359@nixpkgs.nixlore.dev> <321359.rc1649126108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321359#discussion_r1649138288
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krun/package.nix b/pkgs/by-name/kr/krun/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "krun";
> +  version = "0.0.0-unstable-2024-06-18";
> +
> +  src = fetchFromGitHub {
> +    owner = "slp";

The differences between krun and krunvm are: krunvm uses OCI images and relies on buildah to work, it runs a VM. krun is a VM sandbox of your host OS and wraps things in a nice environment for systems like Apple Silicon.
