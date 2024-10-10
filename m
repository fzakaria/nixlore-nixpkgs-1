From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bonsaid: init
Date: Thu, 10 Oct 2024 23:54:52 +0000
Message-ID: <347818.c2406245664@nixpkgs.nixlore.dev>
In-Reply-To: <347818@nixpkgs.nixlore.dev>
References: <347818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347818#issuecomment-2406245664
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**edit**: fixed the manual recursion  by adding `visible = "shallow"`.

----

the manual build is, as typical, failing:
```
$ nix-build nixos/release.nix -A manual.x86_64-linux --builders ""
error: stack overflow (possible infinite recursion)
Cacheable portion of option doc build failed.
Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.

Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
```

the cause seems to be that `services.bonsaid.settings` is a recursive type. i.e. changing this fixes the manual build
```diff
options.transitions = mkOption {
-        type = types.listOf transitionType;
+        type = types.listOf types.anything;
```

my system builds and deploys fine. just the manual fails. surely recursive types aren't so niche as to be incompatible with our manual: any tips?
