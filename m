From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hardware/undervolt: Fix several issues
Date: Fri, 28 Jun 2024 21:11:22 +0000
Message-ID: <320288.rc1659335583@nixpkgs.nixlore.dev>
In-Reply-To: <320288.rc1641904191@nixpkgs.nixlore.dev>
References: <320288@nixpkgs.nixlore.dev> <320288.rc1641904191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320288#discussion_r1659335583
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -165,7 +177,7 @@ in
>  
>      environment.systemPackages = [ cfg.package ];
>  
> -    systemd.services.undervolt = {
> +    systemd.services.undervolt = mkIf hasCliArgs {

> The service will fail to start if no undervolt settings are applied. This disables the service to not pollute the journal with failures.

This is the original version of PR description and probably is the author's motivation.

I am a bit confused about how this service pollutes the journal with failures.  There is no restart logic defined for this service so it only produces **one** failure log after `nixos-rebuild test (or switch)`.

I am not a fan of maintaining a list in assertion.  IMHO, in this case, a runtime failure signal from `nixos-rebuild` is better than an eval time error (assertion).  To sum up, I suggest not adding an assertion.
