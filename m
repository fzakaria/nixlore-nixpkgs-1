From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: experiment with a hook based alternative to buildGoModule
Date: Fri, 29 Nov 2024 22:33:07 +0000
Message-ID: <353526.rc1863972851@nixpkgs.nixlore.dev>
In-Reply-To: <353526.patch.daec2ca2cde7@nixpkgs.nixlore.dev>
References: <353526@nixpkgs.nixlore.dev> <353526.patch.daec2ca2cde7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353526#discussion_r1863972851
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/build-hook.sh b/pkgs/build-support/go/build-hook.sh
> @@ -0,0 +1,140 @@
> +
> +goBuildHook() {

```suggestion
goBuildPhase() {
```

AFAICT, `fooBarHook` is meant to be run when doing `runHook foo`.

Also, I would propose also defining `goBuild`, which runs all the `goBuildPhase` commands except `runHook preBuild` and `runHook postBuild`.  This way, `goBuild` could be inserted into the `pre`- and `post`-phases of other build helpers/workflows. For example, `apptainer` uses the `stdenv.mkDerivation`'s Make-based workflow during configuration and build but still requires the Go modules realization from `goConfigurePhase`. If we have `goConfigure`, we could plug it into `preConfigure` and switch on `dontGoConfigure` and `dontGoBuild`.
