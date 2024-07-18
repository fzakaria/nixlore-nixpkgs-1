From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mricron: init at 1.0.20190902
Date: Thu, 18 Jul 2024 19:06:45 +0000
Message-ID: <301030.rc1683351818@nixpkgs.nixlore.dev>
In-Reply-To: <301030.rc1683316164@nixpkgs.nixlore.dev>
References: <301030@nixpkgs.nixlore.dev> <301030.rc1683316164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301030#discussion_r1683351818
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mricron/package.nix b/pkgs/by-name/mr/mricron/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "mricron";
> +  version = "1.0.20190902";
> +
> +  src = fetchurl {
> +    url = "https://github.com/neurolabusc/MRIcron/releases/download/v${version}/MRIcron_linux.zip";
> +    sha256 = "sha256-C155u9dvYEyWRfTv3KNQFI6aMWIAjgvdSIqMuYVIOQA=";
> +  };

gotcha. This should be just as stable. Could you then please add `lib.sourceTypes.binaryNativeCode` to `meta.sourceProvenance` (See https://nixos.org/manual/nixpkgs/unstable/#lib.sourceTypes.binaryNativeCode)
