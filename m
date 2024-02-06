From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Tue, 06 Feb 2024 01:52:18 +0000
Message-ID: <284507.rc1479132090@nixpkgs.nixlore.dev>
In-Reply-To: <284507.patch.8ba61ebb8acb@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.patch.8ba61ebb8acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1479132090
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -28,6 +28,31 @@ in
>        description = lib.mdDoc "Enable the OCI seccomp BPF hook";
>      };
>  
> +    cdi = mkOption {
> +      type = types.attrs;
> +      default = { };
> +      description = lib.mdDoc ''
> +        This option configures the Container Device Interface (CDI) of the system. Every key of the attribute set will be mapped to a file in /etc/cdi, and is required to be provided in JSON format.

"This option configures" might be a bit redundant for the man page. Maybe decimate to "A declarative CDI specification. Each key corresponds to... Cf. the [specification](...) for ..."
