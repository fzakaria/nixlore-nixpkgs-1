From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Mon, 07 Jul 2025 05:46:06 +0000
Message-ID: <262427.rc2189027313@nixpkgs.nixlore.dev>
In-Reply-To: <262427.rc2130047977@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.rc2130047977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2189027313
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebridge-config-ui-x/package.nix b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      # Required to prevent "ng build" from failing due to
> +      # prompting user for autocompletion
> +      export CI=true
> +    '';
> +
> +  # On darwin, the build failed because openpty() is not declared
> +  # Uses the prebuild version of @homebridge/node-pty-prebuilt-multiarch instead
> +  makeCacheWritable = pkgs.stdenv.hostPlatform.isDarwin;

Sure.
