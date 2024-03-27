From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duplicity: 0.8.23 -> 2.2.3
Date: Wed, 27 Mar 2024 13:06:19 +0000
Message-ID: <299405.rc1541073421@nixpkgs.nixlore.dev>
In-Reply-To: <299405.rc1540570421@nixpkgs.nixlore.dev>
References: <299405@nixpkgs.nixlore.dev> <299405.rc1540570421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299405#discussion_r1541073421
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
> @@ -80,51 +82,50 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -  #
> -  # > OSError: out of pty devices
> -  doCheck = !stdenv.isDarwin;
> +  doCheck = true;
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = self;

I added this because I removed `duplicity --version | grep ${version}` from `preCheck`.

I think you're right that it'll be broken w.r.t. overrides, but `buildPythonApplication` doesn't support `finalAttrs`.

Existing packages tend to do something like:

```
{ lib, python3, fetchPypi, khard, testers }:
[...]
  passthru.tests.version = testers.testVersion { package = khard; };
```

Which would also be unreliable in some cases, but it's at least a popular pattern.
