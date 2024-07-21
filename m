From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 21 Jul 2024 23:17:24 +0000
Message-ID: <324693.rc1685830784@nixpkgs.nixlore.dev>
In-Reply-To: <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1685830784
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
> @@ -1,265 +1,376 @@
> [...]
> +             ${config.postPatch or ""}
> +      '';
> +
> +    makeFlags = [
> +      "XSM_ENABLE=y"
> +      "FLASK_ENABLE=y"
> +
> +      "EFI_VENDOR=nixos"

That's impossible due to sandboxing. You can't access NixOS modules in nixpkgs derivations.
