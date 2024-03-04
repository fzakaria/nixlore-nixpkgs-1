From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] virtualboxKvm: init
Date: Mon, 04 Mar 2024 09:49:41 +0000
Message-ID: <288579.rc1510888042@nixpkgs.nixlore.dev>
In-Reply-To: <288579.patch.a9822fa200f3@nixpkgs.nixlore.dev>
References: <288579@nixpkgs.nixlore.dev> <288579.patch.a9822fa200f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288579#discussion_r1510888042
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-host.nix b/nixos/modules/virtualisation/virtualbox-host.nix
> @@ -114,17 +125,43 @@ in
> [...]
> +      {
> +        assertion = !cfg.addNetworkInterface;
> +        message = "VirtualBox KVM only supports standard NAT networking for VMs. Please turn off virtualisation.virtualbox.host.addNetworkInferface.";
> +      }
> +
> +      {
> +        assertion = !cfg.enableHardening;
> +        message = "VirtualBox KVM is not compatible with hardening: Please turn off virtualisation.virtualbox.host.enableHardening.";

The package itself also needs assertions for incompatibilities that are on the package level. Could you add a similar assertion to the virtualbox package?
