From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonpalace: init at 0.12.0
Date: Thu, 30 Jan 2025 23:16:05 +0000
Message-ID: <376098.rc1936429134@nixpkgs.nixlore.dev>
In-Reply-To: <376098.rc1935825219@nixpkgs.nixlore.dev>
References: <376098@nixpkgs.nixlore.dev> <376098.rc1935825219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376098#discussion_r1936429134
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonpalace/package.nix b/pkgs/by-name/mo/moonpalace/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  vendorHash = "sha256-e5G+28cgUJvUpS1CX/Tinn3gDK8fNEcJi8uv9xMR+5o=";
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = [ "--version" ];
> +  doInstallCheck = true;
> +  dontVersionCheck = true; # FIXME: run `HOME='' moonpalace --version` will fail, need to be fixed

Good to know :), but this becomes a bit more complex because `buildGoModule` does not support `buildGoModule (finalAttrs: { })`, and there is no existing package yet to import from.

Does this then require `let self = ...; in self`?, i.e.
```nix
{  testers }:
let 
  self = buildGoModule {
    /* --- */
    passthru.tests.version = testers.testVersion {
        package = self;
        version = "v${self.version}";
        command = "HOME=$(mktemp -d) ${lib.getExe self} --version";
  };
};
in
self
```

```console
$ nix-build -A moonpalace.tests                                                                    
this derivation will be built:
  /nix/store/y02l5bcyffp8mk22jsh49j7rmblqrh4q-moonpalace-0.12.0-test-version.drv
building '/nix/store/y02l5bcyffp8mk22jsh49j7rmblqrh4q-moonpalace-0.12.0-test-version.drv'...
moonpalace version v0.12.0
/nix/store/gwngxj08dpfcc72mis4pnigkhjnr80vh-moonpalace-0.12.0-test-version 
```
