From: "guiguid" <guiguid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netdata: 1.43.0 -> 1.43.2 and add systemd-journal plugin
Date: Tue, 31 Oct 2023 06:09:22 +0000
Message-ID: <264234.rc1377094678@nixpkgs.nixlore.dev>
In-Reply-To: <264234.rc1376818611@nixpkgs.nixlore.dev>
References: <264234@nixpkgs.nixlore.dev> <264234.rc1376818611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264234#discussion_r1377094678
X-GitHub-Login: guiguid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -318,6 +319,14 @@ in {
>          permissions = "u+rx,g+x,o-rwx";
>        };
>  
> +      "systemd-journal.plugin" = {
> +        source = "${cfg.package}/libexec/netdata/plugins.d/systemd-journal.plugin.org";
> +        capabilities = "cap_sys_admin+ep";

Sure, it seems CAP_SYS_ADMIN is overkill with this plugin.
I need some time to test if limiting to:
```
CAP_DAC_READ_SEARCH
              •  Bypass file read permission checks and directory read
                 and execute permission checks;
```
is enough.
or investigate doing this with  systemd "Protect*" unit options in [systemd.exec(5)](https://man7.org/linux/man-pages/man5/systemd.exec.5.html).
any advices or help are welcome.
