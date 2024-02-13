From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: add package tests
Date: Tue, 13 Feb 2024 13:42:12 +0000
Message-ID: <277530.rc1487878086@nixpkgs.nixlore.dev>
In-Reply-To: <277530.patch.55a283228c07@nixpkgs.nixlore.dev>
References: <277530@nixpkgs.nixlore.dev> <277530.patch.55a283228c07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277530#discussion_r1487878086
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -99,6 +108,24 @@ rec {
> [...]
> +        version = testers.testVersion { package = finalAttrs.finalPackage; };
> +
> +        java-application = testers.testEqualContents {
> +          assertion = "can build and run a trivial Java application";
> +          expected = writeText "expected" ''
> +            hello
> +          '';
> +          actual = runCommand "java-application" {

```suggestion
          actual = runCommand "actual" {
```
