From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Intel VTune
Date: Sun, 28 Jul 2024 23:33:49 +0000
Message-ID: <307132.rc1694359438@nixpkgs.nixlore.dev>
In-Reply-To: <307132@nixpkgs.nixlore.dev>
References: <307132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132#discussion_r1694359438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vtune-sepdk/default.nix b/pkgs/os-specific/linux/vtune-sepdk/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    shadow
> +    su
> +    which
> +  ];
> +  libexecDir = "\${out}/libexec/vtune-sepdk";
> +  modDestDir = "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/platform/x86";
> +  version_majmin = builtins.head (
> +    builtins.match "([0-9]+\.[0-9]+)\.[0-9]+" intel-oneapi-vtune.version

Can't this use lib.versions.majorMinor? Same question for other similar usages.
