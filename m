From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at 0-unstable-2025-01-06
Date: Fri, 24 Jan 2025 14:37:01 +0000
Message-ID: <371817.rc1928779288@nixpkgs.nixlore.dev>
In-Reply-To: <371817.rc1928688134@nixpkgs.nixlore.dev>
References: <371817@nixpkgs.nixlore.dev> <371817.rc1928688134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371817#discussion_r1928779288
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airwindows/package.nix b/pkgs/by-name/ai/airwindows/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    src = fetchzip {
> +      url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/vstsdk3610_11_06_2018_build_37.zip";
> +      sha256 = "0da16iwac590wphz2sm5afrfj42jrsnkr1bxcy93lj7a369ildkj";
> +    };
> +
> +    installPhase = ''
> +      cp -r VST2_SDK $out
> +    '';

I'll consider making a VST2SDK package, wish there was a simple way of adding it to `buildInputs` but unfortunately anything using VST2 has it as a submodule :p
