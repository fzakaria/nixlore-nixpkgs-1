From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: add backdoor based on systemd-ssh-proxy & AF_VSOCK
Date: Sat, 26 Apr 2025 10:05:19 +0000
Message-ID: <392030.rc2061249784@nixpkgs.nixlore.dev>
In-Reply-To: <392030.patch.8869265f93c6@nixpkgs.nixlore.dev>
References: <392030@nixpkgs.nixlore.dev> <392030.patch.8869265f93c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392030#discussion_r2061249784
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -77,6 +78,14 @@ in
>  {
>  
>    options = {
> +    sshBackdoor = {
> +      enable = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = "Whether to turn on the vsock-based SSH backdoor for all VMs.";

```suggestion
        description = "Whether to turn on the VSOCK-based access to all VMs. This provides an unauthenticated access intended for debugging.";
```
