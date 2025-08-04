From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Mon, 04 Aug 2025 11:51:58 +0000
Message-ID: <422076.rc2251250125@nixpkgs.nixlore.dev>
In-Reply-To: <422076.patch.2d0a48912550@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.patch.2d0a48912550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2251250125
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -411,11 +409,8 @@ in
> [...]
>      systemd.services.caddy = {
> -      wants = map (certName: "acme-finished-${certName}.target") vhostCertNames;
> -      after =
> -        map (certName: "acme-selfsigned-${certName}.service") vhostCertNames
> -        ++ map (certName: "acme-${certName}.service") independentCertNames; # avoid loading self-signed key w/ real cert, or vice-versa
> -      before = map (certName: "acme-${certName}.service") dependentCertNames;
> +      wants = map (certName: "acme-${certName}.service") vhostCertNames;
> +      after = map (certName: "acme-${certName}.service") vhostCertNames;

Why did caddy not get the same [`before` constraint](https://github.com/NixOS/nixpkgs/pull/422076/files#diff-c4e76be6d8d687a02103da358697dd78a98738f3a1bc20c52b3a00fbccf2e6a9R919) as httpd?
