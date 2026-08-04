From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Tue, 04 Aug 2026 10:28:59 +0000
Message-ID: <388939.rc3711491413@nixpkgs.nixlore.dev>
In-Reply-To: <388939.patch.0498f12d0010@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.patch.0498f12d0010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r3711491413
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postal/package.nix b/pkgs/by-name/po/postal/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    ];
> +    gemConfig = defaultGemConfig;
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  inherit version src;
> +
> +  pname = "postal";

Even if constructing `rubyEnv` on-the-fly for a new version is currently nontrivial (which requires either expression files, dynamic derivation, or IFD), `finalAttrs` still facilitate overriding.

Inside the phases, you can reference an atteibute(say, `version`) with either `"$version"` or  `"${finalAttrs.version}"`.

```suggestion
stdenv.mkDerivation (finalAttrs:
  pname = "postal";
  version = "3.3.7";
  src = fetchFromGitHub {
    owner = "postalserver";
    repo = "postal";
    tag = finalAttrs.version;
    hash = "sha256-x00TGhJJRUoe/lPVPBDicZ+La1FU7OxkPUba/0/tx0I=";
  };

  rubyEnv = bundlerEnv rec {
    name = "postal-env-${finalAttrs.version}";
    ruby = ruby_3_4;
    gemdir = ./rubyEnv;
    gemset = import (gemdir + "/gemset.nix");
    groups = [
      "default"
      "oidc"
      "assets"
      "development"
      "test"
    ];
    gemConfig = defaultGemConfig;
  };
```
