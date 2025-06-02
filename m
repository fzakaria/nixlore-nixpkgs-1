From: "rrvsh" <rrvsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Mon, 02 Jun 2025 08:47:47 +0000
Message-ID: <412668.rc2120467692@nixpkgs.nixlore.dev>
In-Reply-To: <412668.rc2119363014@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.rc2119363014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2120467692
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/librechat.nix b/nixos/tests/librechat.nix
> @@ -0,0 +1,28 @@
> [...]
> +    services.librechat = {
> +      enable = true;
> +      env = {
> +        CREDS_KEY = "6d6deb03cdfb27ea454f6b9ddd42494bdce4af25d50d8aee454ddce583690cc5";
> +        CREDS_IV = "7c09a571f65ac793611685cc9ab1dbe7";
> +        JWT_SECRET = "29c4dc7f7de15306accf5eddb4cb8a70eb233d9fba4301f8f47f14c8c047ac81";
> +        JWT_REFRESH_SECRET = "f2c1685561f2f570b3e7955df267b5c602ee099f14dc5caa0dacc320580ea180";
> +        MONGO_URI = "mongodb://localhost:27017";

They are not, hahaha. They're generated from https://www.librechat.ai/toolkit/creds_generator because the app will crash on startup if these environment variables aren't set. Intended usage is to set them from secrets using the credential option, like the example in my options.
