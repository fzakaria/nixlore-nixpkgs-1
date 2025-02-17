From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Feb 2025 22:56:14 +0000
Message-ID: <374647.rc1958838011@nixpkgs.nixlore.dev>
In-Reply-To: <374647.patch.007ba54110a6@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.patch.007ba54110a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958838011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firezone-headless-client/package.nix b/pkgs/by-name/fi/firezone-headless-client/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "firezone";
> +    repo = "firezone";
> +    tag = "headless-client-${version}";
> +    hash = "sha256-0Py15R6PZJJ/SMHOgMZGw6ZSfbQirjkTFVAUGk1gDLE=";
> +    # FIXME: Remove once https://github.com/firezone/firezone/pull/8095 is in
> +    postFetch = ''
> +      ${lib.getExe git} -C $out apply ${./0000-load-system-ca-certs.patch}

```suggestion
      ${lib.getExe gitMinimal} -C $out apply ${./0000-load-system-ca-certs.patch}
```
