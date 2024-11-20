From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Wed, 20 Nov 2024 17:39:54 +0000
Message-ID: <353651.rc1850739759@nixpkgs.nixlore.dev>
In-Reply-To: <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1850739759
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,245 @@
> [...]
> +          global.database_path = lib.mkOption {
> +            type = lib.types.str;
> +            default = "/var/lib/conduwuit/";
> +            readOnly = true;
> +            description = ''
> +              Path to the conduwuit database, the directory where conduwuit will save its data.
> +              Note that due to using the DynamicUser feature of systemd, this value should not be changed
> +              and is set to be read only.

```suggestion
            description = ''
              Path to the conduwuit database, the directory where conduwuit will save its data.
              To change this value the DynamicUser feature has to be disabled for the conduwuit
              systemd service.
```
Move this to a assertion since there is no way to override a read only option.
