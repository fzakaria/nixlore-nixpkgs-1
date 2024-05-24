From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add settingsFile option
Date: Fri, 24 May 2024 09:41:41 +0000
Message-ID: <314173.rc1613191955@nixpkgs.nixlore.dev>
In-Reply-To: <314173.patch.7826b9f24ece@nixpkgs.nixlore.dev>
References: <314173@nixpkgs.nixlore.dev> <314173.patch.7826b9f24ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314173#discussion_r1613191955
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -186,7 +196,10 @@ in
>            WorkingDirectory = cfg.dataDir;
>            User = cfg.user;
>            Group = cfg.group;
> -          EnvironmentFile = [ environmentFile ];
> +          EnvironmentFile = [
> +            cfg.settingsFile
> +            environmentFile

In the description of `services.healthchecks.settings` you said variables from `settingsFile` have priority, however you made it here so `settings` have priority over `settingsFile`.

> If the same variable is set twice from these files, the files will be read in the order they are specified and the later setting will override the earlier setting.
[source](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#EnvironmentFile=:~:text=If%20the%20same%20variable%20is%20set%20twice%20from%20these%20files%2C%20the%20files%20will%20be%20read%20in%20the%20order%20they%20are%20specified%20and%20the%20later%20setting%20will%20override%20the%20earlier%20setting.)
