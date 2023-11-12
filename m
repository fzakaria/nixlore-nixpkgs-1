From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zxtune: init at r5054
Date: Sun, 12 Nov 2023 21:13:01 +0000
Message-ID: <265519.rc1390483623@nixpkgs.nixlore.dev>
In-Reply-To: <265519.r1726328494@nixpkgs.nixlore.dev>
References: <265519@nixpkgs.nixlore.dev> <265519.r1726328494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265519#discussion_r1390483623
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zxtune/default.nix b/pkgs/applications/audio/zxtune/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +  ];
> +
> +  buildPhase = let
> +    setOptionalSupport = name: var:
> +      "support_${name}=" + (if (var) then "1" else "");
> +    makeOptsCommon = [
> +      ''-j$NIX_BUILD_CORES''
> +      ''root.version=${version}''

Not `r${version}`?
