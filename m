From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Tue, 16 Jan 2024 20:52:41 +0000
Message-ID: <276866.rc1454020938@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1454020938
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +in
> +{
> +  meta.maintainers = [ lib.maintainers.thubrecht ];
> +
> +  options.services.bupstash = {
> +    package = mkPackageOption pkgs "bupstash" { };
> +
> +    server = {

I think the name of this option is misleading. It makes me think that there is a "bupstash server" service which runs, however repositories are just plain folders and this merely configures SSH access. Maybe the nomenclature and phrasing of the borgbackup module could be a good inspiration here. They are very upfront at communicating that that option is about configuring SSH access.
