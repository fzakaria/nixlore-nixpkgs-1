From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rnnoise: 2021-01-22 -> 0.2
Date: Sat, 27 Apr 2024 20:23:28 +0000
Message-ID: <305348.rc1581901758@nixpkgs.nixlore.dev>
In-Reply-To: <305348.rc1581877465@nixpkgs.nixlore.dev>
References: <305348@nixpkgs.nixlore.dev> <305348.rc1581877465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305348#discussion_r1581901758
X-GitHub-Login: JohnRTitor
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

Done. Thanks!
