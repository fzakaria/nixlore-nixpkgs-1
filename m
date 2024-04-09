From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib: support alternative type names
Date: Tue, 09 Apr 2024 17:16:59 +0000
Message-ID: <300664.c2045724496@nixpkgs.nixlore.dev>
In-Reply-To: <300664@nixpkgs.nixlore.dev>
References: <300664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300664#issuecomment-2045724496
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `submoduleWith`'s `description` should do what you want:
```diff
diff --git a/nix/common.nix b/nix/common.nix
index 39b27d4..f7cbe83 100644
--- a/nix/common.nix
+++ b/nix/common.nix
@@ -75,7 +75,10 @@ rec {
             mkSubmoduleOption =
               options:
               lib.mkOption {
-                type = lib.types.nullOr (lib.types.submodule { inherit options; });
+                type = lib.types.nullOr (lib.types.submoduleWith {
+                  description = "My type";
+                  modules = [ { inherit options; } ];
+                });
                 default = null;
               };

```
=>

~~~md
#### `workflows.<name>.on.branch_protection_rule`

**Type**:
```text
null or (My type)
```
~~~
