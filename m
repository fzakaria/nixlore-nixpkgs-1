From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Fri, 18 Jul 2025 10:02:53 +0000
Message-ID: <424188.rc2215640515@nixpkgs.nixlore.dev>
In-Reply-To: <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2215640515
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
> @@ -0,0 +1,162 @@
> [...]
> +      default = "rustical";
> +      description = "Group under which the rustical service runs.";
> +    };
> +  };
> +
> +  config =
> +    let
> +      dataDir = "/var/lib/rustical";

non blocking suggestion: it is a good idea to allow configuring datadir via `systemd.tmpfiles.settings`, see for eg.
https://github.com/NixOS/nixpkgs/pull/348588/files#diff-f7430984fbe3b2232ba4d88741af61dd3d92e44de8ae98ffb1bc87dccf842126R107-R112
