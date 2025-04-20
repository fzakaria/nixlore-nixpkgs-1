From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 20 Apr 2025 13:44:15 +0000
Message-ID: <361571.rc2051728210@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.8f5d24c1b2a4@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.8f5d24c1b2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2051728210
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl-setup-script.nix b/nixos/modules/services/networking/pihole-ftl-setup-script.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  LoginAPI
> +
> +  ${builtins.concatStringsSep "\n" (
> +    map (payload: lib.pipe payload [
> +      lib.strings.escapeShellArg
> +      (payload: "addList ${payload}")
> +    ]) payloads

```suggestion
    map (
      payload:
      lib.pipe payload [
        lib.strings.escapeShellArg
        (payload: "addList ${payload}")
      ]
    ) payloads
```
