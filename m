From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] dart: Use Nix instead of Pub
Date: Tue, 31 Oct 2023 10:36:16 +0000
Message-ID: <263345.rc1377382894@nixpkgs.nixlore.dev>
In-Reply-To: <263345.patch.5a5db92870a3@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev> <263345.patch.5a5db92870a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345#discussion_r1377382894
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
> @@ -26,41 +45,52 @@
> [...]
>    };
> +
>    inherit (dartHooks.override { inherit dart; }) dartConfigHook dartBuildHook dartInstallHook dartFixupHook;
>  
> -  baseDerivation = stdenv.mkDerivation (finalAttrs: args // {
> -    inherit sdkSetupScript pubGetScript dartCompileCommand dartOutputType
> -      dartRuntimeCommand dartCompileFlags dartJitFlags runtimeDependencies;
> +  baseDerivation = stdenv.mkDerivation (finalAttrs: (builtins.removeAttrs args [ "gitHashes" "sdkSourceBuilders" "pubspecLock" ]) // {

I think `"customSourceBuilders"` should also be in the list, right?

Edit: fixed
