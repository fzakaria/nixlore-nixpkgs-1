From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: add glibc.dev to default includes
Date: Tue, 11 Jun 2024 10:22:49 +0000
Message-ID: <319033.rc1634599665@nixpkgs.nixlore.dev>
In-Reply-To: <319033.patch.771b6e02d87d@nixpkgs.nixlore.dev>
References: <319033@nixpkgs.nixlore.dev> <319033.patch.771b6e02d87d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319033#discussion_r1634599665
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpftrace/package.nix b/pkgs/by-name/bp/bpftrace/package.nix
> @@ -48,6 +51,7 @@ stdenv.mkDerivation rec {
>    # Pull BPF scripts into $PATH (next to their bcc program equivalents), but do
>    # not move them to keep `${pkgs.bpftrace}/share/bpftrace/tools/...` working.
>    postInstall = ''
> +    wrapProgram $out/bin/bpftrace --add-flags "-I ${glibc.dev}/include"

Not a 100% sure if this is the right thing to do in the presence of cross-compilation. I assume there is some way to get the correct include path from `stdenv` somehow and set it up. but IDK how.
