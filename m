From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-tui: use finalAttrs
Date: Sun, 01 Jun 2025 14:35:03 +0000
Message-ID: <412892.rc2119214830@nixpkgs.nixlore.dev>
In-Reply-To: <412892.patch.325bd5ca4ad6@nixpkgs.nixlore.dev>
References: <412892@nixpkgs.nixlore.dev> <412892.patch.325bd5ca4ad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412892#discussion_r2119214830
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-tui/package.nix b/pkgs/by-name/po/podman-tui/package.nix
> @@ -43,9 +42,9 @@ buildGoModule rec {
>      [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
>  
>    passthru.tests.version = testers.testVersion {

Not directly related, but you could replace the tester with
```suggestion
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = "version";
  doInstallCheck = true;
```
