From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: properly built sharp dependency against system libvips
Date: Sat, 14 Jun 2025 11:54:01 +0000
Message-ID: <415805.rc2146867464@nixpkgs.nixlore.dev>
In-Reply-To: <415805.patch.ad0130f5774d@nixpkgs.nixlore.dev>
References: <415805@nixpkgs.nixlore.dev> <415805.patch.ad0130f5774d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415805#discussion_r2146867464
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zipline.nix b/nixos/tests/zipline.nix
> @@ -5,6 +5,9 @@
>    meta.maintainers = with lib.maintainers; [ defelo ];
>  
>    nodes.machine = {
> +    # Testing with a CPU without SSE 4.2 support
> +    # to ensure native libvips is used
> +    virtualisation.qemu.options = [ "-cpu core2duo" ];

This doesn't seem to work on `aarch64-linux` unfortunately (see [ofborg logs](https://logs.ofborg.org/?key=nixos/nixpkgs.415805&attempt_id=370b8c5a-1a3e-4827-ac8d-c199e8858203)). Since this is an x86 issue anyway (iiuc) I would suggest to use something like `lib.mkIf pkgs.stdenv.hostPlatform.isx86 [ "-cpu core2duo" ]` here.
