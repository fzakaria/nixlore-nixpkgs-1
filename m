From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2025.1.4
Date: Sat, 01 Feb 2025 20:54:16 +0000
Message-ID: <378350.rc1938343844@nixpkgs.nixlore.dev>
In-Reply-To: <378350.patch.c823d3ae1a9f@nixpkgs.nixlore.dev>
References: <378350@nixpkgs.nixlore.dev> <378350.patch.c823d3ae1a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378350#discussion_r1938343844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnick/package.nix b/pkgs/by-name/li/libnick/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  libmaddy-markdown,
> +  testers,
> +  nix-update-script,
> +  withLibsecret ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isDarwin,
> +}:
> +assert lib.assertMsg (
> +  (!withLibsecret) -> stdenv.hostPlatform.isDarwin
> +) "libsecret is only optional on Darwin";

```suggestion
```
I would say we don't expose it if we need an assertion
