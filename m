From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mediamtx: restart service on failure
Date: Fri, 17 Jan 2025 16:50:14 +0000
Message-ID: <374588.rc1920472672@nixpkgs.nixlore.dev>
In-Reply-To: <374588.patch.dddf352e5906@nixpkgs.nixlore.dev>
References: <374588@nixpkgs.nixlore.dev> <374588.patch.dddf352e5906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374588#discussion_r1920472672
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mediamtx.nix b/nixos/modules/services/video/mediamtx.nix
> @@ -66,6 +66,7 @@ in
>          Group = "mediamtx";
>          SupplementaryGroups = lib.mkIf cfg.allowVideoAccess "video";
>          ExecStart = "${cfg.package}/bin/mediamtx /etc/mediamtx.yaml";
> +        Restart = "always";

```suggestion
        Restart = "on-failure";
```
https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#Restart=
