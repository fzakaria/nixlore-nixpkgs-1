From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Thu, 25 Apr 2024 22:50:10 +0000
Message-ID: <306616.rc1580221202@nixpkgs.nixlore.dev>
In-Reply-To: <306616.rc1580215987@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev> <306616.rc1580215987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#discussion_r1580221202
X-GitHub-Login: Princemachiavelli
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

I think just `pos = __curPos;` is sufficient unless there's a better option.
