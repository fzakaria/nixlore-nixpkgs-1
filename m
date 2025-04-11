From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cosmic-notifications: refactor
Date: Fri, 11 Apr 2025 14:55:44 +0000
Message-ID: <397800.rc2039713850@nixpkgs.nixlore.dev>
In-Reply-To: <397800.rc2039039489@nixpkgs.nixlore.dev>
References: <397800@nixpkgs.nixlore.dev> <397800.rc2039039489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397800#discussion_r2039713850
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-notifications/package.nix b/pkgs/by-name/co/cosmic-notifications/package.nix
> @@ -31,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ];
>  
>    dontUseJustBuild = true;
> +  dontUseJustCheck = true;

Without this, `checkPhase` doesn't do anything. And changing the test target to the correct one, would require `clippy` to work

```
Running phase: checkPhase
no test target found in just, doing nothing
Running phase: glibPreInstallPhase
```
