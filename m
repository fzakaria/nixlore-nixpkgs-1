From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upsun: init at 5.0.12
Date: Thu, 04 Apr 2024 12:51:15 +0000
Message-ID: <299451.rc1551620111@nixpkgs.nixlore.dev>
In-Reply-To: <299451.patch.6805bd7bb0f1@nixpkgs.nixlore.dev>
References: <299451@nixpkgs.nixlore.dev> <299451.patch.6805bd7bb0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299451#discussion_r1551620111
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upsun/package.nix b/pkgs/by-name/up/upsun/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  arch = if stdenvNoCC.isAarch64 then "arm64" else "amd64";
> +  platform = "${os}_${arch}";
> +in
> +stdenvNoCC.mkDerivation rec {
> +  pname = "upsun";
> +  version = "5.0.12";
> +
> +  src = fetchurl {

```nix
src = {
  x86_64-linux = fetchurl {
    url = "https://github.com/platformsh/cli/releases/download/${version}/upsun_${version}_linux_amd64.tar.gz";
    hash = "sha256-svEPMVY7r7pAoXwFIMYqCEduqR3Nkocaguf2nIGt+G8=";
  };
  aarch64-linux = fetchurl {
    url = "https://github.com/platformsh/cli/releases/download/${version}/upsun_${version}_linux_arm64.tar.gz";
    hash = "sha256-ZraS/PqSPL/kcj5o6hzDdL70IV2IWXOma6OHCiXIDQc=";
  };
}.${stdenvNoCC.system} or (throw "${pname}-${version}: ${stdenvNoCC.system} is unsupported.");
```

This would be cleaner. Also `sha256` is deprecated, use `hash` with SRI hash instead.
