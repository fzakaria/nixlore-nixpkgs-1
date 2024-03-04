From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] virtualboxKvm: init
Date: Mon, 04 Mar 2024 21:22:10 +0000
Message-ID: <288579.rc1511815866@nixpkgs.nixlore.dev>
In-Reply-To: <288579.rc1510888042@nixpkgs.nixlore.dev>
References: <288579@nixpkgs.nixlore.dev> <288579.rc1510888042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288579#discussion_r1511815866
X-GitHub-Login: blitz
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

I've added a similar assertion in the package. See the last commit.
