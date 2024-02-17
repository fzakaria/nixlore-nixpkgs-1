From: "LogicalOverflow" <LogicalOverflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `isabelle build` fails when generating a document
Date: Sat, 17 Feb 2024 13:39:15 +0000
Message-ID: <289529.c1950186700@nixpkgs.nixlore.dev>
In-Reply-To: <289529@nixpkgs.nixlore.dev>
References: <289529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289529#issuecomment-1950186700
X-GitHub-Login: LogicalOverflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using [this overlay](https://git.sr.ht/~lgcl/nuv/tree/2b57f0390aab722a50f8a9ffe36f155c3f310b21/item/overlays/isabelle-copy.nix) as a workaround for now, that patches the `copy_file` function and allows me to build documents with Isabelle:
```nix
final: prev:

{
  isabelle = prev.isabelle.overrideAttrs (old: {
    patches = (old.patches or []) ++ [./isabelle-copy.patch];
  });
}
```
And the patch:
```patch
diff --git a/src/Pure/System/isabelle_system.scala b/src/Pure/System/isabelle_system.scala
index 687014f..9b211a2 100644
--- a/src/Pure/System/isabelle_system.scala
+++ b/src/Pure/System/isabelle_system.scala
@@ -215,6 +215,9 @@ object Isabelle_System {
         Files.copy(src.toPath, target.toPath,
           StandardCopyOption.COPY_ATTRIBUTES,
           StandardCopyOption.REPLACE_EXISTING)
+        if (src.toPath().toAbsolutePath().startsWith("/nix/store/")) {
+          target.setWritable(true)
+        }
       }
       catch {
         case ERROR(msg) =>
```

The check, if the path starts with `/nix/store` doesn't feel like a good way to check if we are copying from the nix-store, but I am not sure what the "correct" way to do this would be.
