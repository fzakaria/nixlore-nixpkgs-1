From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Fri, 24 May 2024 02:07:01 +0000
Message-ID: <295155.rc1612595580@nixpkgs.nixlore.dev>
In-Reply-To: <295155.patch.b0fcfa88cf11@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev> <295155.patch.b0fcfa88cf11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#discussion_r1612595580
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/hook.nix b/pkgs/by-name/ha/hare/hook.nix
> @@ -0,0 +1,62 @@
> [...]
> +  arch = stdenv.targetPlatform.uname.processor;
> +  harePropagationInputs = builtins.filter (
> +    drv:
> +    builtins.any (inputName: lib.getName drv == inputName) [
> +      "harec"
> +      "qbe"
> +    ]
> +  ) hare.nativeBuildInputs;

it may be less fragile to expose these in hare's `passthru` attribute and then reference them here as `harePropagationInputs = [ hare.passthru.harec hare.passthru.qbe ];`
