From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] archivebox: 0.6.2 -> 0.7.2
Date: Sat, 30 Dec 2023 10:41:16 +0000
Message-ID: <277647.rc1438552055@nixpkgs.nixlore.dev>
In-Reply-To: <277647.rc1438510246@nixpkgs.nixlore.dev>
References: <277647@nixpkgs.nixlore.dev> <277647.rc1438510246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277647#discussion_r1438552055
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postlight-parser/package.nix b/pkgs/by-name/po/postlight-parser/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "postlight";
> +    repo = "parser";
> +    rev = "v${version}";
> +    hash = "sha256-k6m95FHeJ+iiWSeY++1zds/bo1RtNXbnv2spaY/M+L0=";
> +  };
> +
> +  packageJSON = "${src}/package.json";

Because `mkYarnPackage` reads version, name, etc. from package.json. Since that's done at eval time it's IFD.
