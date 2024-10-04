From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Fri, 04 Oct 2024 00:13:14 +0000
Message-ID: <346043.rc1786960165@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.c5c276b6cbfa@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.c5c276b6cbfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786960165
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  postInstall = ''
> +    mv "$out/bin/mig.sh" "$out/bin/mig"
> +    chmod a+x "$out/bin/mig"
> +    patchShebangs --build "$out/bin/mig"
> +
> +    substituteInPlace "$out/bin/mig" \
> +      --replace-fail 'arch=`/usr/bin/arch`' 'arch=${stdenv.targetPlatform.darwinArch}' \

For the platform arch?
