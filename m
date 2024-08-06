From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeshow: init at 1.2.1
Date: Tue, 06 Aug 2024 10:21:35 +0000
Message-ID: <332658.rc1705290919@nixpkgs.nixlore.dev>
In-Reply-To: <332658.patch.220f0db432b6@nixpkgs.nixlore.dev>
References: <332658@nixpkgs.nixlore.dev> <332658.patch.220f0db432b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332658#discussion_r1705290919
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freeshow/package.nix b/pkgs/by-name/fr/freeshow/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +          hash = "sha256-RBI8IkxY6Xd36vCVDJy9sqpEisB/48hwQo+mg5XTCOs=";
> +        };
> +      }
> +      .${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
> +
> +  appimageContents = appimageTools.extract { inherit pname version src; };
> +
> +  meta = {

The meta parameters have [order](https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes). You want `description` then `homepage`, and `mainProgram` then `platforms`.
