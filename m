From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: init at unstable-2023-11-08
Date: Thu, 09 Nov 2023 00:18:18 +0000
Message-ID: <266138.rc1387336033@nixpkgs.nixlore.dev>
In-Reply-To: <266138.patch.44267aa084b8@nixpkgs.nixlore.dev>
References: <266138@nixpkgs.nixlore.dev> <266138.patch.44267aa084b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266138#discussion_r1387336033
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +      "softbuffer-0.2.0" = "sha256-VD2GmxC58z7Qfu/L+sfENE+T8L40mvUKKSfgLmCTmjY=";
> +      "taffy-0.3.11" = "sha256-8gctP/nRiYxTSDrLyXi/oQbA7bE41ywgMbyotY1N8Zk=";
> +    };
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace justfile --replace '#!/usr/bin/env' "#!$(command -v env)"
> +  '';

Is there a reason this is here? I don't see this substring (or anything like it) in `justfile` and when building I get a warning: `substituteStream(): WARNING: pattern '#!/usr/bin/env' doesn't match anything in file 'justfile'`
