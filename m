From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonup-rs: init at 0.9.0
Date: Tue, 03 Jun 2025 16:10:59 +0000
Message-ID: <412257.rc2124348066@nixpkgs.nixlore.dev>
In-Reply-To: <412257.rc2115268563@nixpkgs.nixlore.dev>
References: <412257@nixpkgs.nixlore.dev> <412257.rc2115268563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412257#discussion_r2124348066
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonup-rs/package.nix b/pkgs/by-name/pr/protonup-rs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "Protonup-rs";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-wD0R1aVYcLwTg21k3fHu+asTjYq9vI0X9GzyVg5yAvw=";
> +  };
> +
> +  cargoHash = "sha256-6FQDpL74h13eughrB+ZDnWQ3zb2XDRwe/TtOYY4PK9I=";
> +
> +  doCheck = false;

If you either:
- Only disable `downloads::tests`
- Only fetch the binary crate with `fetchCrate`

`doCheck` does not need to be false.

I'd say the first option is the best here, as they do ship 4 other tests which work fine in the sandbox. Patch:
```patch
diff --git a/pkgs/by-name/pr/protonup-rs/package.nix b/pkgs/by-name/pr/protonup-rs/package.nix
index 6e2508db70..ec1ccbe089 100644
--- a/pkgs/by-name/pr/protonup-rs/package.nix
+++ b/pkgs/by-name/pr/protonup-rs/package.nix
@@ -18,8 +18,10 @@
   useFetchCargoVendor = true;
   cargoHash = "sha256-6FQDpL74h13eughrB+ZDnWQ3zb2XDRwe/TtOYY4PK9I=";

-  # Requires internet access
-  doCheck = false;
+  checkFlags = [
+    # Requires internet access
+    "--skip=downloads::tests"
+  ];

   meta = {
     mainProgram = "protonup-rs";
```
