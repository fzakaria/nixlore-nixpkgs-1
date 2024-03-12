From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juce: enable extras (includes Projucer)
Date: Tue, 12 Mar 2024 22:39:52 +0000
Message-ID: <288898.rc1522201339@nixpkgs.nixlore.dev>
In-Reply-To: <288898.patch.41dd3cca21e1@nixpkgs.nixlore.dev>
References: <288898@nixpkgs.nixlore.dev> <288898.patch.41dd3cca21e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288898#discussion_r1522201339
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/juce/package.nix b/pkgs/by-name/ju/juce/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    makeWrapper
> +  ];
> +
> +  cmakeFlags = [
> +    "-DJUCE_BUILD_EXTRAS=ON"

Maybe we should have an override in inputs to disable this. It can be on by default (I think this is the only way it can get cached without creating an entry in `all-packages.nix`?), but it might not always be desirable to have this.
