From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 10 Oct 2025 00:29:50 +0000
Message-ID: <380731.rc2418240856@nixpkgs.nixlore.dev>
In-Reply-To: <380731.patch.f5d45f349977@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.patch.f5d45f349977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2418240856
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,114 @@
> [...]
> +    BonusPlay
> +    arunoruto
> +  ];
> +
> +  options.services.beszel.agent = {
> +    enable = lib.mkEnableOption "beszel agent";
> +    package = lib.mkPackageOption pkgs "beszel" { };
> +    openFirewall = lib.mkEnableOption "Open the firewall port (default 45876).";

Description will become `"Whether to enable Open the firewall port (default 45876).."`

```suggestion
    openFirewall = (lib.mkEnableOption "") // {
      description = "Whether to open the firewall port (default 45876).";
    };
```
