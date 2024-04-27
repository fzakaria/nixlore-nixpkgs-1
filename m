From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rnnoise: 2021-01-22 -> 0.2
Date: Sat, 27 Apr 2024 18:21:29 +0000
Message-ID: <305348.rc1581877465@nixpkgs.nixlore.dev>
In-Reply-To: <305348.patch.614eb0b602d1@nixpkgs.nixlore.dev>
References: <305348@nixpkgs.nixlore.dev> <305348.patch.614eb0b602d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305348#discussion_r1581877465
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rnnoise/default.nix b/pkgs/development/libraries/rnnoise/default.nix
> @@ -1,28 +1,46 @@
> [...]
> +  default_model_hash = "sha256-SsgcXAiE7EvVkHAmqq4WIJt7ds2df3GvWCCUovmPS0M=";
> +
> +  model = fetchurl {
> +    url = if (modelUrl == "") then finalAttrs.default_model_url else modelUrl;
> +    hash = if (modelHash == "") then finalAttrs.default_model_hash else modelHash;
> +  };
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```

`*Phase` shouldn't be overridden
