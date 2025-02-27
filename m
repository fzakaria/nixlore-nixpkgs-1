From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: fix script startup with python > 3.11 on darwin, modernize a little
Date: Thu, 27 Feb 2025 20:52:36 +0000
Message-ID: <385356.rc1974321639@nixpkgs.nixlore.dev>
In-Reply-To: <385356.patch.6a544936b36d@nixpkgs.nixlore.dev>
References: <385356@nixpkgs.nixlore.dev> <385356.patch.6a544936b36d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385356#discussion_r1974321639
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
> @@ -35,6 +35,7 @@ buildPythonApplication rec {
>    propagatedBuildInputs = with python3Packages; [
>      setproctitle
>      dnspython
> +    setuptools

I think you could put this in the `build-system` argument instead, see docs here: https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters
