From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netdata: 1.43.0 -> 1.43.2 and add systemd-journal plugin
Date: Mon, 30 Oct 2023 21:24:09 +0000
Message-ID: <264234.rc1376818611@nixpkgs.nixlore.dev>
In-Reply-To: <264234.patch.043522789b99@nixpkgs.nixlore.dev>
References: <264234@nixpkgs.nixlore.dev> <264234.patch.043522789b99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264234#discussion_r1376818611
X-GitHub-Login: RaitoBezarius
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

If I read your commit message, I still cannot know why I do need `CAP_SYS_ADMIN`, is this recommended by netdata? Is this the most minimal capability? See https://man7.org/linux/man-pages/man7/capabilities.7.html for examples (`CAP_SYS_ADMIN` is explicitly a capability to **avoid**, it is too powerful).
