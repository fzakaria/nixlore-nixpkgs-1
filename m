From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add configurePostgres option
Date: Thu, 06 Mar 2025 01:48:22 +0000
Message-ID: <386877.rc1982441416@nixpkgs.nixlore.dev>
In-Reply-To: <386877.rc1980321573@nixpkgs.nixlore.dev>
References: <386877@nixpkgs.nixlore.dev> <386877.rc1980321573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386877#discussion_r1982441416
X-GitHub-Login: SuperSandro2000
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

That's mostly because the database name and user must match (for permissions and support for differences got removed from postgres) and in many modules that it js just hardcoded to make things simpler.

I can change the assertion so that user and DB must match. That would allow a bit more flexibility.
