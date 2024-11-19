From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mopidy: restart the systemd service on failure
Date: Tue, 19 Nov 2024 12:44:27 +0000
Message-ID: <357250.rc1848294542@nixpkgs.nixlore.dev>
In-Reply-To: <357250.patch.90dfafee3599@nixpkgs.nixlore.dev>
References: <357250@nixpkgs.nixlore.dev> <357250.patch.90dfafee3599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357250#discussion_r1848294542
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
> @@ -83,6 +83,7 @@ in {
>        description = "mopidy music player daemon";
>        serviceConfig = {
>          ExecStart = "${mopidyEnv}/bin/mopidy --config ${concatStringsSep ":" ([mopidyConf] ++ cfg.extraConfigFiles)}";
> +        Restart = "always";

```suggestion
        Restart = "on-failure";
```
This is what's [recommended](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#Restart=) upstream and helps prevent the service from restarting even when you are trying to stop it
