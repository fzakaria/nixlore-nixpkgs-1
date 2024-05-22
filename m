From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: package und use upstream systemd unit
Date: Wed, 22 May 2024 13:30:20 +0000
Message-ID: <313634.rc1609961107@nixpkgs.nixlore.dev>
In-Reply-To: <313634.patch.336232debdc9@nixpkgs.nixlore.dev>
References: <313634@nixpkgs.nixlore.dev> <313634.patch.336232debdc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313634#discussion_r1609961107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -73,61 +73,56 @@ in {
> [...]
> +      packages = [ cfg.package ];
> +      services.stalwart-mail = {
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "local-fs.target" "network.target" ];
> +        serviceConfig = {
> +          ExecStart = [
> +            ""
> +            "${cfg.package}/bin/stalwart-mail --config=${configFile}"

```suggestion
            "${lib.getExe cfg.package} --config=${configFile}"
```
we should set meta.mainProgram tbh
