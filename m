From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: 0.6.6 -> 0.7.0
Date: Sat, 05 Apr 2025 14:24:31 +0000
Message-ID: <394608.rc2029883908@nixpkgs.nixlore.dev>
In-Reply-To: <394608.rc2029812937@nixpkgs.nixlore.dev>
References: <394608@nixpkgs.nixlore.dev> <394608.rc2029812937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394608#discussion_r2029883908
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c3/c3c/package.nix b/pkgs/by-name/c3/c3c/package.nix
> @@ -1,61 +1,75 @@
> [...]
>    curl,
>    libxml2,
>    libffi,
>    xar,
> -  versionCheckHook,
> +  rev ? "unknown",
> +  debug ? false,
> +  checks ? false,

Usually we run package tests, unless they are very expensive (> ~100 CPU-hours).
Upstream CI is good, but usually they test with different library versions than what we have in nixpkgs. So I'd say the default here should be `true`.
