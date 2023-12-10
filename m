From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_setup-hooks/separate-debug-info.sh:_provide_`do?= =?utf-8?q?ntCompressDebugSection=E2=80=A6?=
Date: Sun, 10 Dec 2023 14:23:04 +0000
Message-ID: <273096.rc1421760202@nixpkgs.nixlore.dev>
In-Reply-To: <273096.patch.48c9ee5c875e@nixpkgs.nixlore.dev>
References: <273096@nixpkgs.nixlore.dev> <273096.patch.48c9ee5c875e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273096#discussion_r1421760202
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -377,6 +377,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    outputs = [ "out" "dev" ] ++ (lib.optional (!buildLibsOnly) "man");
>  
> +
> +  # Current `bpftool` can't handle BPF objects with compressed secrtions
> +  # at least on i686-linux:
> +  #   https://github.com/NixOS/nixpkgs/pull/272009#issuecomment-1846205807

Upstream bpftool seems to be quite active, I'd be surprised if they'd not be interested in this being an issue. Can we open an issue at https://github.com/libbpf/bpftool?
