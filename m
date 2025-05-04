From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Sun, 04 May 2025 14:05:43 +0000
Message-ID: <403862.rc2072627309@nixpkgs.nixlore.dev>
In-Reply-To: <403862.patch.2c503c36992b@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.patch.2c503c36992b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2072627309
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  callPackage,
> +  # attention:
> +  #   static and shared are both required for tests building(buildTests)
> +  withStatic ? true,
> +  withShared ? true,
> +  buildExamples ? false,
> +  buildTests ? true,
> +  buildAll ? false,

```diff
-  withStatic ? true,
-  withShared ? true,
-  buildExamples ? false,
-  buildTests ? true,
-  buildAll ? false,
+  sobjectizer
+ 
+  withStatic ? stdenv.hostPlatform.isStatic,
+  withShared ? !withStatic,
```

The `sobjectizer` reference is not a mistake here btw 😄 look further down for some cool tricks with `passthru.tests`
