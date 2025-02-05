From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-policy-agent: 0.70.0 -> 1.1.0, matrix-authentication-service: 0.12.0 -> 0.13.0
Date: Wed, 05 Feb 2025 23:15:35 +0000
Message-ID: <374272.c2638244376@nixpkgs.nixlore.dev>
In-Reply-To: <374272@nixpkgs.nixlore.dev>
References: <374272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374272#issuecomment-2638244376
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we need to add the following for the MAS build to succeed:
```
diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
index 3cfdd48c8899..ccf684cd3f15 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/package.nix
+++ b/pkgs/by-name/ma/matrix-authentication-service/package.nix
@@ -35,6 +35,7 @@ rustPlatform.buildRustPackage rec {
   };

   npmRoot = "frontend";
+  npmFlags = [ "--legacy-peer-deps" ];

   nativeBuildInputs = [
     pkg-config
```

That should fix the error:
```
npm warn ERESOLVE overriding peer dependency
npm warn While resolving: react-copy-to-clipboard@5.1.0
npm warn Found: react@19.0.0
npm warn node_modules/react
npm warn   react@"^19.0.0" from the root project
npm warn   60 more (@floating-ui/react, @floating-ui/react-dom, ...)
npm warn
npm warn Could not resolve dependency:
npm warn peer react@"^16.8.0 || ^17.0.0 || ^18.0.0 || ^19.0.0-beta" from @storybook/react@8.5.1
```
