From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netdata: 1.43.0 -> 1.43.2 and add systemd-journal plugin
Date: Mon, 30 Oct 2023 21:24:38 +0000
Message-ID: <264234.rc1376818964@nixpkgs.nixlore.dev>
In-Reply-To: <264234.rc1376818611@nixpkgs.nixlore.dev>
References: <264234@nixpkgs.nixlore.dev> <264234.rc1376818611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264234#discussion_r1376818964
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

At least, make it clear in the code with a comment `# This is recommended by netdata in XYZ` and in the commit that the set of permissions required induce necessarily CAP_SYS_ADMIN because no other capability enable this set of needed features.
