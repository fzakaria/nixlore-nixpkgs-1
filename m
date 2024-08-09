From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vapoursynth-{bm3d,bm3dcuda,bm3dcpu,bm3dhip,dfttest,hqdn3d,knlmeanscl,wnnm},vs-{dfttest2,dfttest2cuda,dfttest2gcc,dfttest2hip,nlm-cuda,nlm-ispc},neo_{dfttest,f3kdb}: init
Date: Fri, 09 Aug 2024 12:39:22 +0000
Message-ID: <333321.rc1711390093@nixpkgs.nixlore.dev>
In-Reply-To: <333321.patch.e447ccc568fc@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev> <333321.patch.e447ccc568fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321#discussion_r1711390093
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vs-dfttest2/package.nix b/pkgs/by-name/vs/vs-dfttest2/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +# Based on project's CI
> +gcc12Stdenv.mkDerivation (finalAttrs: {
> +  pname = "vs-dfttest2";
> +  version = "7";
> +
> +  src = fetchFromGitHub {
> +    fetchSubmodules = true;

You could use a separately packaged `vectorclass` instead of fetching submodules.
