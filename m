From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clatd: add module and test
Date: Sun, 28 Apr 2024 17:33:41 +0000
Message-ID: <305844.rc1582252045@nixpkgs.nixlore.dev>
In-Reply-To: <305844.patch.0c42398c9df8@nixpkgs.nixlore.dev>
References: <305844@nixpkgs.nixlore.dev> <305844.patch.0c42398c9df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305844#discussion_r1582252045
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/clatd.nix b/nixos/modules/services/networking/clatd.nix
> @@ -0,0 +1,80 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.clatd = {
> +      description = "464XLAT CLAT daemon";
> +      documentation = [ "man:clatd(8)" ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];

```suggestion
      after = [ "network-online.target" ];
      wants = [ "network-online.target" ];
```
