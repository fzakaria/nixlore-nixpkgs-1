From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration-ng fails to parse escaped newlines
Date: Tue, 17 Sep 2024 21:11:02 +0000
Message-ID: <342642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342642
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

See title. It also may fail to correctly parse comments within such blocks as well, but unsure.

### Steps To Reproduce

1. Create a systemd unit in config e.g.

   ```nix
   systemd.services.mytestsvc.ExecStart = ''
     foo \
     # ignored
     ; ignored
       bar \
       baz
   '';
   ```
2. Try to switch configuration (though this might only happen on the second switch, trying to parse existing config?)
3. Fails with
   ```
   Error: Failed to parse systemd unit file /etc/systemd/system/mytestsvc.service

   Caused by:
       0: Failed parse unit file as INI
       1: expecting "[Some('='), Some(':')]" but found EOF.
   ```

### Expected behavior
Per `man systemd.syntax`, this is valid syntax:

> Lines ending in a backslash are concatenated with the following line while reading and the backslash is replaced by a space character. … When a comment line or lines follow a line ending with a backslash, the comment block is ignored, so the continued line is concatenated with whatever follows the comment block.

The value of `ExecStart` should thus be parsed to `foo    bar    baz` (I may have gotten the spaces wrong there)

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Patch for failing example test case (may not be perfect):

```diff
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
index 802b5e64f101..28a362ffdf0c 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
@@ -2141,4 +2141,35 @@ fn parse_systemd_ini() {
             );
         }
     }
+
+    #[test]
+    fn parse_systemd_ini_escaped_newline() {
+        // Ensure we don't attempt to unescape content in unit files.
+        // https://github.com/NixOS/nixpkgs/issues/315602
+        {
+            let mut unit_info = HashMap::new();
+
+            let test_unit = std::io::Cursor::new(
+                r#"[Unit]
+ExecStart=foo \
+# ignored
+bar \
+; ignored
+baz
+"#,
+            );
+            super::parse_systemd_ini(&mut unit_info, test_unit).unwrap();
+
+            assert_eq!(
+                unit_info
+                    .get("Unit")
+                    .unwrap()
+                    .get("ExecStart")
+                    .unwrap()
+                    .first()
+                    .unwrap(),
+                "foo  bar  baz"
+            );
+        }
+    }
 }
```

### Notify maintainers

@jmbaur

also @emilazy due to authoring https://github.com/NixOS/nixpkgs/pull/339727

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.50, NixOS, 24.11 (Vicuna), 24.11.20240911.4f807e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/2pw5bsq1r80lcvvh2wp89m142nln1zpl-source`
```

I was running dry-activate to a config using nixpkgs @ 99dc8785f6a0adac95f5e2ab05cc2e1bf666d172

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342642
