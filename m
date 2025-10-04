From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipa: fix proper hostname handling
Date: Sat, 04 Oct 2025 12:00:04 +0000
Message-ID: <274560.rc2403937011@nixpkgs.nixlore.dev>
In-Reply-To: <274560.patch.722ad5aa9a5d@nixpkgs.nixlore.dev>
References: <274560@nixpkgs.nixlore.dev> <274560.patch.722ad5aa9a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274560#discussion_r2403937011
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -210,7 +210,7 @@ in {
>  
>        ipa_domain = ${cfg.domain}
>        ipa_server = _srv_, ${cfg.server}
> -      ipa_hostname = ${config.networking.hostName}.${cfg.domain}
> +      ipa_hostname = ${config.networking.fqdn}

```suggestion
      ipa_hostname = ${cfg.ipaHostname}
```
