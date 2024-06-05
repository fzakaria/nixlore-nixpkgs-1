From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Wed, 05 Jun 2024 06:37:39 +0000
Message-ID: <306616.rc1627064365@nixpkgs.nixlore.dev>
In-Reply-To: <306616.rc1580215987@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev> <306616.rc1580215987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#discussion_r1627064365
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/22.nix b/pkgs/development/compilers/openjdk/22.nix
> @@ -44,217 +43,234 @@
> [...]
> +  '';
> +
> +  disallowedReferences = [ jdk-bootstrap' ];
> 
> -    disallowedReferences = [ openjdk-bootstrap ];
> +  meta = import ./meta.nix lib featureVersion;
> 
> -    pos = builtins.unsafeGetAttrPos "feature" version;

For reference: https://github.com/NixOS/nix/issues/10036
