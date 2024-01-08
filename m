From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-guest-configs: 20211116.00 -> 20231214.00
Date: Mon, 08 Jan 2024 22:02:42 +0000
Message-ID: <279690.rc1445393968@nixpkgs.nixlore.dev>
In-Reply-To: <279690.patch.26e2b7b42dcc@nixpkgs.nixlore.dev>
References: <279690@nixpkgs.nixlore.dev> <279690.patch.26e2b7b42dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279690#discussion_r1445393968
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-guest-configs/default.nix b/pkgs/tools/virtualization/google-guest-configs/default.nix
> @@ -23,9 +23,7 @@ stdenv.mkDerivation rec {
>      substitute ${./fix-paths.patch} fix-paths.patch \
>        --subst-var out \
>        --subst-var-by nvme "${nvme-cli}/bin/nvme" \
> -      --subst-var-by sh "${stdenv.shell}" \
> -      --subst-var-by umount "${util-linux}/bin/umount" \
> -      --subst-var-by logger "${util-linux}/bin/logger"

unclear if we still need `util-linux` as a `binDep` if we aren't patching anything in? probably not, but i guess i need to test this on a GCE VM
