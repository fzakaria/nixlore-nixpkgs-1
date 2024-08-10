From: "AtaraxiaSjel" <AtaraxiaSjel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn: change obfs4 executable name to lyrebird
Date: Sat, 10 Aug 2024 18:34:44 +0000
Message-ID: <333719.rc1712686832@nixpkgs.nixlore.dev>
In-Reply-To: <333719.patch.debd515edb8a@nixpkgs.nixlore.dev>
References: <333719@nixpkgs.nixlore.dev> <333719.patch.debd515edb8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333719#discussion_r1712686832
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ivpn/default.nix b/pkgs/tools/networking/ivpn/default.nix
> @@ -69,7 +69,7 @@ builtins.mapAttrs (pname: attrs: buildGoModule (attrs // rec {
>        substituteInPlace daemon/service/platform/platform_linux_release.go \
>          --replace 'installDir := "/opt/ivpn"' "installDir := \"$out\"" \
>          --replace 'obfsproxyStartScript = path.Join(installDir, "obfsproxy/obfs4proxy")' \
> -        'obfsproxyStartScript = "${obfs4}/bin/obfs4proxy"' \
> +        'obfsproxyStartScript = "${obfs4}/bin/lyrebird"' \

I think it would be better to change to:
```suggestion
        'obfsproxyStartScript = "${lib.getExe obfs4}"' \
```
