From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-fuzzer: init at 0-unstable-2020-12-23
Date: Mon, 05 Aug 2024 23:27:30 +0000
Message-ID: <332586.rc1704719070@nixpkgs.nixlore.dev>
In-Reply-To: <332586.rc1704703158@nixpkgs.nixlore.dev>
References: <332586@nixpkgs.nixlore.dev> <332586.rc1704703158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332586#discussion_r1704719070
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smc-fuzzer/package.nix b/pkgs/by-name/sm/smc-fuzzer/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  swiftPackages,
> +  fetchFromGitHub,
> +  stdenv,
> +}:
> +
> +# This isn’t just useful for fuzzing; it can also be used to explicitly

I don't think there are any hard guidelines w.r.t what's allowed or not in `longDescription`, but something akin to this comment would definitely be relevant.

```nix
meta.longDescription = ''
  `smc-fuzzer` isn’t just useful for fuzzing; it can also be used to explicitly
  communicate with the SMC. This makes it useful in system management,
  e.g. querying / controlling the charge status of an Apple laptop.
'';
```
