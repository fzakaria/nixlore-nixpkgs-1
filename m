From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu-vm: implement `virtualization.tpm.provisioning`
Date: Thu, 12 Dec 2024 03:45:04 +0000
Message-ID: <364379.rc1881340378@nixpkgs.nixlore.dev>
In-Reply-To: <364379.rc1881339274@nixpkgs.nixlore.dev>
References: <364379@nixpkgs.nixlore.dev> <364379.rc1881339274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364379#discussion_r1881340378
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tpm-ek/default.nix b/nixos/tests/tpm-ek/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +          enable = true;
> +          tctiEnvironment.enable = true;
> +        };
> +
> +        virtualisation.tpm = {
> +          enable = true;
> +          provisioning = ''
> +            export PATH=${

I guess we could, user can still override the `PATH` to test a tpm2-tools patch without relying on an overlay.
