From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Tue, 29 Apr 2025 12:45:33 +0000
Message-ID: <397658.rc2066252180@nixpkgs.nixlore.dev>
In-Reply-To: <397658.patch.65d159f75c82@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.patch.65d159f75c82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2066252180
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpclib/package.nix b/pkgs/by-name/rp/rpclib/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "rpclib";
> +  version = "2.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "rpclib";
> +    repo = "rpclib";
> +    rev = "v${version}";
> +    sha256 = "0dlbkl47zd2fkxwbn93w51wmvfr8ssp4zribn5wi4cpiky44a4g9";

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "rpclib";
  version = "2.3.0";

  src = fetchFromGitHub {
    owner = "rpclib";
    repo = "rpclib";
    rev = "v${finalAttrs.version}";
    sha256 = "0dlbkl47zd2fkxwbn93w51wmvfr8ssp4zribn5wi4cpiky44a4g9";
```
