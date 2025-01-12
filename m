From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lm_sensors: fix build, split outputs, modernize and remove perl from library closure
Date: Sun, 12 Jan 2025 17:38:44 +0000
Message-ID: <373242.rc1912499408@nixpkgs.nixlore.dev>
In-Reply-To: <373242.patch.dcd56b155a32@nixpkgs.nixlore.dev>
References: <373242@nixpkgs.nixlore.dev> <373242.patch.dcd56b155a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373242#discussion_r1912499408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lm_sensors/package.nix b/pkgs/by-name/lm/lm_sensors/package.nix
> @@ -2,41 +2,63 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/lm-sensors/lm-sensors/pull/483/commits/7a6170f07d05cc6601b4668f211e9389f2e75286.patch";
> +      hash = "sha256-Q49quv3eXeMvY3jgZFs/F7Rljbq4YyehIDIlsgmloBQ=";
> +    })
> +  ];
> +
> +  outputs = [
> +    "bin"

5 outputs are a lot for such a small tool. We can probably drop the bin output without any impact
