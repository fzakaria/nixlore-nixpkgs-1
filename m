From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add configurePostgres option
Date: Thu, 06 Mar 2025 08:46:11 +0000
Message-ID: <386877.rc1982935098@nixpkgs.nixlore.dev>
In-Reply-To: <386877.rc1980321573@nixpkgs.nixlore.dev>
References: <386877@nixpkgs.nixlore.dev> <386877.rc1980321573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386877#discussion_r1982935098
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -191,8 +208,34 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = cfg.configurePostgres -> cfg.user == defaultUser;

I understand that they must match, but we do control both here, so I don't see the problem?
