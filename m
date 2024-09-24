From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages: refactor extension checks with helper
Date: Tue, 24 Sep 2024 21:28:12 +0000
Message-ID: <343486.rc1774114221@nixpkgs.nixlore.dev>
In-Reply-To: <343486.rc1772014254@nixpkgs.nixlore.dev>
References: <343486@nixpkgs.nixlore.dev> <343486.rc1772014254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343486#discussion_r1774114221
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgjwt.nix b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
> @@ -19,7 +19,17 @@ stdenv.mkDerivation {
>  
>    passthru.updateScript = unstableGitUpdater { };
>  
> -  passthru.tests = { inherit (nixosTests) pgjwt; };
> +  passthru.tests = {
> +    inherit (nixosTests) pgjwt;

Took the liberty of pushing a fix. Will finish the review tomorrow, getting tired now, sorry!
