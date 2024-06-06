From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grafana-alloy: init at 1.1.1
Date: Thu, 06 Jun 2024 18:10:24 +0000
Message-ID: <317741.rc1630004616@nixpkgs.nixlore.dev>
In-Reply-To: <317741.patch.255eb15db319@nixpkgs.nixlore.dev>
References: <317741@nixpkgs.nixlore.dev> <317741.patch.255eb15db319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317741#discussion_r1630004616
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      "-s"
> +      "-w"
> +      # https://github.com/grafana/alloy/blob/3201389252d2c011bee15ace0c9f4cdbcb978f9f/Makefile#L110
> +      "-X ${prefix}.Branch=v${version}"
> +      "-X ${prefix}.Version=${version}"
> +      "-X ${prefix}.Revision=v${version}"
> +      "-X ${prefix}.BuildUser=nix"
> +      "-X ${prefix}.BuildDate=1980-01-01T00:00:00Z"

Nit, but can we please make this 1970 instead of 1980?
This is something that low-key bothers me for quite some time now in our `grafana-agent` derivation.

Either
```suggestion
      "-X ${prefix}.BuildDate=1970-01-01T00:00:01Z"
```
or
```suggestion
      "-X ${prefix}.BuildDate=1970-01-01T00:00:00Z"
```
