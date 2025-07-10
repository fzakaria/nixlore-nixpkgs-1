From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] teleport_17: 17.5.3 -> 17.5.4; teleport_16: 16.5.11 -> 16.5.13
Date: Thu, 10 Jul 2025 19:38:51 +0000
Message-ID: <423289.rc2198557100@nixpkgs.nixlore.dev>
In-Reply-To: <423289.rc2192584330@nixpkgs.nixlore.dev>
References: <423289@nixpkgs.nixlore.dev> <423289.rc2192584330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423289#discussion_r2198557100
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teleport_16/package.nix b/pkgs/by-name/te/teleport_16/package.nix
> @@ -2,9 +2,9 @@
> [...]
> -  version = "16.5.11";
> -  hash = "sha256-uLis1oRTr5J2bKaJtnVAIQ0ixYT8BYLo4jQPcdFp82s=";
> -  vendorHash = "sha256-OcVHckqxpTVz6Gaemt3+9WxBQc5D5QBxb3IMGOMq4LI=";
> -  pnpmHash = "sha256-JQca2eFxcKJDHIaheJBg93ivZU95UWMRgbcK7QE4R10=";
> +  version = "16.5.13";
> +  hash = "sha256-X9Ujgvp+2dFCoku0tjGW4W05X8QrnExFE+H1kMhf91A=";
> +  vendorHash = "sha256-0+7xbIONnZs7dPpfpHPmep+k4XxQE8TS/eKz4F5a3V0=";
> +  pnpmHash = "sha256-waBzmNs20wbuoBDObVFnJjEYs3NJ/bzQksVz7ltMD7M=";

https://github.com/NixOS/nixpkgs/pull/422975 fixes the permission mismatch when using `pnpm.fetchDeps` on different environments. If this is the cause, you'll be able to fix it by opting into a newer version:
```nix
# file: pkgs/by-name/te/teleport/package.nix
    pnpmDeps = pnpm_10.fetchDeps {
      inherit src pname version;
      hash = pnpmHash;
      fetcherVersion = 2;
    };
```

I'm getting the `sha256-waBzmNs20wbuoBDObVFnJjEYs3NJ/bzQksVz7ltMD7M=` hash, it would be helpful if you could share your pnpm deps with the `sha256-IISTLreZSBrF1VDmXSDK6EFpn0o9sOxQDgDmwFNocRA=` hash :)
