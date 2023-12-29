From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Fri, 29 Dec 2023 05:11:07 +0000
Message-ID: <272895.rc1437990419@nixpkgs.nixlore.dev>
In-Reply-To: <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev> <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#discussion_r1437990419
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-access-server/package.nix b/pkgs/by-name/wg/wg-access-server/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  proxyVendor = true; # darwin/linux hash mismatch
> +  vendorHash = "sha256-aEJu3dTKyu2d/xI03DEeOqNl0nkAPkURF/AK7mOf5A4=";
> +
> +  CGO_ENABLED = 1;
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  doCheck = false;

Only one package (`internal/dnsproxy`) fails tests due to requiring network access, other tests seem to pass OK.

How about something like
```suggestion
  checkFlags = [ "-skip=TestDNSProxy_ServeDNS" ];
```
