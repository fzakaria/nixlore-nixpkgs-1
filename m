From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmrc-paye-tools: init at 24.1.24086.542
Date: Tue, 21 May 2024 08:40:40 +0000
Message-ID: <312536.rc1607894300@nixpkgs.nixlore.dev>
In-Reply-To: <312536.patch.318ff3ae107a@nixpkgs.nixlore.dev>
References: <312536@nixpkgs.nixlore.dev> <312536.patch.318ff3ae107a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312536#discussion_r1607894300
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmrc-paye-tools/package.nix b/pkgs/by-name/hm/hmrc-paye-tools/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    runScript = "${installer}/bin/payetools-rti-24.1.24086.542-linux";
> +  };
> +
> +  package = stdenv.mkDerivation {
> +    name = "hmrc-paye-tools";
> +    version = "24.1.24086.542";
> +
> +    phases = [ "buildPhase" ];

Do not set `phases` directly. Use `dontUnpack`, `dontInstall`, `dontFixup`, etc.
