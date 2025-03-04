From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add configurePostgres option
Date: Tue, 04 Mar 2025 22:16:15 +0000
Message-ID: <386877.rc1980321573@nixpkgs.nixlore.dev>
In-Reply-To: <386877.patch.51b454284f65@nixpkgs.nixlore.dev>
References: <386877@nixpkgs.nixlore.dev> <386877.patch.51b454284f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386877#discussion_r1980321573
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

Why do you restrict it to the default user "healtchecks"?

I think if we are adding a layer like, mostly to ensure the existence of the DB and user, we could leave the user customizable with no cost. There's already an option here, using that might result in even code than adding an extra assertion for that case.
