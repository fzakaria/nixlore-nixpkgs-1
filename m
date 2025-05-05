From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/k3b: remove module as obsolete"
Date: Mon, 05 May 2025 08:32:04 +0000
Message-ID: <404257.rc2073046943@nixpkgs.nixlore.dev>
In-Reply-To: <404257.rc2073028107@nixpkgs.nixlore.dev>
References: <404257@nixpkgs.nixlore.dev> <404257.rc2073028107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404257#discussion_r2073046943
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/k3b.nix b/nixos/modules/programs/k3b.nix
> @@ -1,11 +1,53 @@
> [...]
> +  options.programs.k3b = {
> +    enable = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = ''
> +        Whether to enable k3b, the KDE disk burning application.
> +
> +        Additionally to installing `k3b` enabling this will

Do you mean the security wrappers? I didn't change anything about the module, just added it back. This has always been the blessed way to burn CDs with k3b. From the manual:
![image](https://github.com/user-attachments/assets/0fbde2f4-21c6-46d3-bb4f-791fb5f7a866)
