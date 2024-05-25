From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: vendor subprojects locally
Date: Sat, 25 May 2024 19:15:46 +0000
Message-ID: <314270.rc1614825618@nixpkgs.nixlore.dev>
In-Reply-To: <314270.patch.d3860aab8d68@nixpkgs.nixlore.dev>
References: <314270@nixpkgs.nixlore.dev> <314270.patch.d3860aab8d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314270#discussion_r1614825618
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -57,9 +58,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      url = "https://download.qemu.org/qemu-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-7PVTf+q5JkG5nXSC9VHyGV06W9NKzvnVK/v/NTpgc5c=";
> +    hash = "sha256-PY/I4qCQj6Q0n8iFzQSHMGimMk0T6o8QAzUGQjF70YI=";
> +    nativeBuildInputs = [ cacert git meson ];
> +    postFetch = ''
> +      (
> +        cd "$out"
> +        for prj in subprojects/*.wrap; do

According to the error message in the upstream `configure` script ( https://github.com/qemu/qemu/blob/v8.2.4/configure#L782 ) it should be enough to invoke `meson subprojects download` once in the top-level folder. This has worked well for me and then we would not need this for-loop. Does that work for your case as well?
