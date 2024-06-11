From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/localsend: init
Date: Tue, 11 Jun 2024 14:50:08 +0000
Message-ID: <311189.rc1635029411@nixpkgs.nixlore.dev>
In-Reply-To: <311189.patch.e69e59cbced2@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev> <311189.patch.e69e59cbced2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189#discussion_r1635029411
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/localsend.nix b/nixos/modules/programs/localsend.nix
> @@ -0,0 +1,27 @@
> [...]
> +  firewallPort = 53317;
> +in {
> +  options.programs.localsend = {
> +    enable = mkEnableOption "localsend, an open source cross-platform alternative to AirDrop";
> +
> +    openFirewall = mkOption {
> +      description = ''
> +        Whether to open the firewall port ${builtins.toString firewallPort} for receiving files.

```suggestion
        Whether to open the firewall port ${toString firewallPort} for receiving files.
```
