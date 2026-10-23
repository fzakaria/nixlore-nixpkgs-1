From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Fri, 23 Oct 2026 20:00:38 +0000
Message-ID: <263295.c6373605150@nixpkgs.nixlore.dev>
In-Reply-To: <263295@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#issuecomment-6373605150
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now at the point where I need some expert help to continue. Some things are still triggering the warning in the eval tests. I can't get a stack trace, because if I try to change the warning to an assertion, or add `builtins.throw` in front of the warning message, the error disappears.

```patch
diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index cab41a811112..b400249c6565 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -225,6 +225,8 @@ in
       '';
     };

+    assertions = [ {assertion = config.environment.defaultPackages == [ ]; message = "fail";} ];
+
     warnings =
       lib.optional (config.environment.defaultPackages != [ ])
         "`environment.defaultPackages` is set to a non-empty value in ${(lib.elemAt options.environment.defaultPackages.definitionsWithLocations 0).file}. It is highly recommended to set it to `[]`. The `environment.defaultPackages` option will be removed in a future release.";
```

So the question becomes which NixOS tests (hopefully not all!) which will need `environment.defaultPackages = []` for the eval tests to pass.
