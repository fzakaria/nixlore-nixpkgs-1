From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub: init at 2.3.1
Date: Sat, 12 Dec 2026 11:50:37 +0000
Message-ID: <601219.rc4898368163@nixpkgs.nixlore.dev>
In-Reply-To: <601219.patch.df267b1a7e02@nixpkgs.nixlore.dev>
References: <601219@nixpkgs.nixlore.dev> <601219.patch.df267b1a7e02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601219#discussion_r4898368163
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212115037.K-3t7xdssLiFr9VxiwdxowvJxi8GMZq_Gv5nynylMwQ@z>

> diff --git a/pkgs/by-name/su/sub/package.nix b/pkgs/by-name/su/sub/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "juanibiapina";
> +    repo = "sub";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-iE8b912YGlJ3ibezxScrc9T0up7jVjECPWtbr0edIuo=";
> +  };
> +
> +  cargoHash = "sha256-xssWBuVJceVzP60cg2ONtJ8Q4QQI5RRu+DHf2LCkNAE=";
> +

I’ve taken another look at the [documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md), and as far as I can tell, you’re missing [`nativeCheckInputs = [versionCheckHook];`](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook). This will only work  if your CLI has a `--version` flag; otherwise, things get a bit tricky. Please give that a try—if it doesn’t work, then we can consider that particular point settled.
