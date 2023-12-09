From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala-cli: 1.0.5 -> 1.1.0
Date: Sat, 09 Dec 2023 00:05:35 +0000
Message-ID: <272308.rc1421129216@nixpkgs.nixlore.dev>
In-Reply-To: <272308.patch.6ae04cdf6e5f@nixpkgs.nixlore.dev>
References: <272308@nixpkgs.nixlore.dev> <272308.patch.6ae04cdf6e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272308#discussion_r1421129216
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -49,6 +49,15 @@ stdenv.mkDerivation {
> [...]
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    $out/bin/scala-cli version --offline
> +
> +    runHook postInstallCheck
> +  '';

I'd prefer something like the following, so that the version is actually tested:

```suggestion
  passthru.tests.version = testers.testVersion {
    package = scala-cli;
    command = "scala-cli version --offline";
  };
```
