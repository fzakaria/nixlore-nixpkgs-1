From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: Expose the unpatched kernel
Date: Tue, 02 Apr 2024 17:16:35 +0000
Message-ID: <299736.r1974463440@nixpkgs.nixlore.dev>
In-Reply-To: <299736@nixpkgs.nixlore.dev>
References: <299736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299736#pullrequestreview-1974463440
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit hacky. Thinking about this a bit more, I think this would be a better solution:

```diff
diff --git a/lib/modules.nix b/lib/modules.nix
index 93f892bd28c1..f39ade5e2f91 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -807,6 +807,9 @@ let
 
     in warnDeprecation opt //
       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
+        # The merged value before applying the options `apply` function to it.
+        # In general though, `apply` should not be used, it's an anti-pattern.
+        beforeApply = res.mergedValue;
         inherit (res.defsFinal') highestPrio;
         definitions = map (def: def.value) res.defsFinal;
         files = map (def: def.file) res.defsFinal;
```

With this, you could do `options.boot.kernelPackages.beforeApply` to get the value before `apply` was called. This would work for all options like that.

Would you be willing to make that change to the module system? Other than the above, you'll need to add a test for it in [`lib/tests/module.sh`](https://github.com/NixOS/nixpkgs/blob/8d5a3b099241f8fce1c66f0f1e1e11e30cf1a8cc/lib/tests/modules.sh).
