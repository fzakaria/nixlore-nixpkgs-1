From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Wed, 25 Sep 2024 12:53:16 +0000
Message-ID: <339059.rc1775175163@nixpkgs.nixlore.dev>
In-Reply-To: <339059.rc1775091854@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev> <339059.rc1775091854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#discussion_r1775175163
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "auth-v(.*)"
> +    ];
> +  };

Regarding `sqlite3_flutter_libs` it seems `pubspec.lock.json` was filtered:

```patch
--- pubspec.lock.json.orig
+++ pubspec.lock.json
@@ -1815,16 +1815,6 @@
       "source": "hosted",
       "version": "2.4.3"
     },
-    "sqlite3_flutter_libs": {
-      "dependency": "direct main",
-      "description": {
-        "name": "sqlite3_flutter_libs",
-        "sha256": "62bbb4073edbcdf53f40c80775f33eea01d301b7b81417e5b3fb7395416258c1",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.5.24"
-    },
     "stack_trace": {
       "dependency": "transitive",
       "description": {
```

If it is an acceptable solution could be easier to maintain automating it in the update script than adding new versions of `sqlite` to `pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix` from time to time?
