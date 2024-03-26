From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions-gui: init at 0.4.4
Date: Tue, 26 Mar 2024 23:14:47 +0000
Message-ID: <269518.rc1540224171@nixpkgs.nixlore.dev>
In-Reply-To: <269518.patch.1899cb0f36b7@nixpkgs.nixlore.dev>
References: <269518@nixpkgs.nixlore.dev> <269518.patch.1899cb0f36b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269518#discussion_r1540224171
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mouse-actions.nix b/nixos/modules/programs/mouse-actions.nix
> @@ -3,13 +3,39 @@
> [...]
> -    options.programs.mouse-actions = {
> -      enable = lib.mkEnableOption ''
> -        mouse-actions udev rules. This is a prerequisite for using mouse-actions without being root.
> +{
> +  options.programs.mouse-actions = {
> +    enable = lib.mkEnableOption ''
> +      mouse-actions udev rules. This is a prerequisite for using mouse-actions without being root.
> +    '';

This should not say that it specifically adds the udev rules anymore. Maybe simply

```suggestion
    enable = lib.mkEnableOption "mouse-actions";
```
