From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth-tpm2-totp: init
Date: Wed, 23 Jul 2025 16:17:02 +0000
Message-ID: <424861.rc2226082127@nixpkgs.nixlore.dev>
In-Reply-To: <424861.patch.b5bbf6f901d3@nixpkgs.nixlore.dev>
References: <424861@nixpkgs.nixlore.dev> <424861.patch.b5bbf6f901d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424861#discussion_r2226082127
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth-tpm2-totp.nix b/nixos/modules/system/boot/plymouth-tpm2-totp.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    meta.maintainers = with lib.maintainers; [ majiir ];
> +
> +    assertions = [
> +      {
> +        assertion = cfg.enable -> config.boot.initrd.systemd.enable;

```suggestion
        assertion = config.boot.initrd.systemd.enable;
```
correct me if i'm wrong, but the first part isn't needed right?
