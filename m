From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uniex: init at 0.1.6
Date: Sun, 02 Mar 2025 09:48:46 +0000
Message-ID: <371096.rc1976585361@nixpkgs.nixlore.dev>
In-Reply-To: <371096.rc1964585071@nixpkgs.nixlore.dev>
References: <371096@nixpkgs.nixlore.dev> <371096.rc1964585071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371096#discussion_r1976585361
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/uniex/package.nix b/pkgs/by-name/un/uniex/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  vendorHash = "sha256-JC8ihhdogyeeQ6BaLDoxzQ5VnK9zQ+Mc2Z68z4WvcE8=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

Sure! Sorry, I did not give a lot of context.
Setting `passthru.updateScript` will actually tell the update bot how to update this package.
Maybe the bot tries something nonetheless if this attribute is not set, but it is more robust to have it.

Regarding `versionCheckHook`, it helps check that the packaged program can successfully run (`foo—- version`) at build time and that the correct version is packaged.
Such low-effort checks prevent obvious packaging mishaps, which is essential when we rely on automation to update the packages.
