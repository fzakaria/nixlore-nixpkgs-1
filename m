From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Feb 2025 22:57:28 +0000
Message-ID: <374647.rc1958838610@nixpkgs.nixlore.dev>
In-Reply-To: <374647.patch.ba5ab8aa3d85@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.patch.ba5ab8aa3d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958838610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firezone-gateway/package.nix b/pkgs/by-name/fi/firezone-gateway/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "firezone";
> +    repo = "firezone";
> +    tag = "gateway-${version}";
> +    hash = "sha256-BXfEQ5KQMZDiHgMr9+rfI650qeDeF1TgKIqFShz2Ztc=";
> +    # FIXME: Remove once https://github.com/firezone/firezone/pull/8095 is in
> +    postFetch = ''
> +      ${lib.getExe git} -C $out apply ${./0000-load-system-ca-certs.patch}

```suggestion
      ${lib.getExe gitMinimal} -C $out apply ${./0000-load-system-ca-certs.patch}
```
