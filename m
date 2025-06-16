From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: use new completions
Date: Mon, 16 Jun 2025 11:36:52 +0000
Message-ID: <417218.rc2149728103@nixpkgs.nixlore.dev>
In-Reply-To: <417218.patch.40d5a353e8bc@nixpkgs.nixlore.dev>
References: <417218@nixpkgs.nixlore.dev> <417218.patch.40d5a353e8bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417218#discussion_r2149728103
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -314,6 +315,9 @@ rec {
>          outputs = [ "out" ];
>  
>          installPhase =
> +          let
> +            emulator = stdenv.hostPlatform.emulator buildPackages;
> +          in

Seems that the consensus is to not use emulation for doc generation: https://github.com/NixOS/nixpkgs/pull/406310. Related https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2443991607
