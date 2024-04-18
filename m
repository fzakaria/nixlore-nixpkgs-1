From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Thu, 18 Apr 2024 09:23:00 +0000
Message-ID: <279789.rc1570349060@nixpkgs.nixlore.dev>
In-Reply-To: <279789.patch.eb6459a233c5@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.patch.eb6459a233c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1570349060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linuxhw-edid-fetcher/package.nix b/pkgs/by-name/li/linuxhw-edid-fetcher/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +#   let
> +#     edids = (linuxhw-edid-fetcher.override {
> +#       displays = {
> +#         PG278Q_2014 = [ "PG278Q" "2014" ];
> +#       };
> +#     });
> +#   in
> +#     "${edids}/lib/firmware/edid/PG278Q_2014.bin";

```suggestion
#   let
#     edids = linuxhw-edid-fetcher.override {
#       displays.PG278Q_2014 = [ "PG278Q" "2014" ];
#     };
#   in
#     "${edids}/lib/firmware/edid/PG278Q_2014.bin";
```
we can minimize that example a bit further, to make it easier to understand
