From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logica: init at 1.3.14159265358
Date: Wed, 15 Jul 2026 02:50:23 +0000
Message-ID: <378389.rc3584135762@nixpkgs.nixlore.dev>
In-Reply-To: <378389.patch.62e477981263@nixpkgs.nixlore.dev>
References: <378389@nixpkgs.nixlore.dev> <378389.patch.62e477981263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378389#discussion_r3584135762
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logica/default.nix b/pkgs/development/python-modules/logica/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +    # Only sqlite and duckdb queries can run in the sandbox
> +    substituteInPlace logica/common/logica_test.py --replace-fail \
> +      '  """Run one test."""' \
> +      '  """Run one test."""
> +      if any(f"@Engine(\"{engine}\")" in open(src).read()
> +             for engine in ["bigquery", "psql"]):
> +        return'

@rskew on darwin sandbox /tmp is not isolated

```
@@ -42,6 +43,13 @@ buildPythonPackage (finalAttrs: {
       if any(f"@Engine(\"{engine}\")" in open(src).read()
              for engine in ["bigquery", "psql"]):
         return'
+
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # Do not write/read sqlite test files to shared /tmp, which causes conflicts on macOS
+      substituteInPlace logica/integration_tests/sqlite_file_test.l --replace-fail \
+        '/tmp/sqlite_file_test_data.txt' \
+        'sqlite_file_test_data.txt'
+    ''}
   '';
```
