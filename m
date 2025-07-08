From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: Allow for building games with other dotnet versions
Date: Tue, 08 Jul 2025 13:01:51 +0000
Message-ID: <423252.c3048873108@nixpkgs.nixlore.dev>
In-Reply-To: <423252@nixpkgs.nixlore.dev>
References: <423252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423252#issuecomment-3048873108
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tested exporting your project?  The fix above isn't enough to make exporting work for me.

Exporting does work if I do:

```
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -67,7 +67,7 @@ let

   arch = stdenv.hostPlatform.linuxArch;

-  dotnet-sdk = dotnetCorePackages.sdk_8_0-source;
+  dotnet-sdk = dotnetCorePackages.sdk_9_0-source;

   dottedVersion = lib.replaceStrings [ "-" ] [ "." ] version + lib.optionalString withMono ".mono";
```

but that requires running `godot-mono.fetch-deps`, which makes it impractical.

I think I'd rather not do the change I proposed above (`--set-default` &c), because it's like to break people who have another dotnet in their environment that they aren't intending to use with godot *.  It also keeps a dependency on dotnet-sdk_8 even when you're not using it.

If I can make it work, I think my preferred solution would be to split the wrapper into its own derivation so that it can be overridden without rebuilding godot itself.

(*) Maybe I'm overestimating the breakage.  `buildDotnetModule` has a similar concept with `useDotnetFromEnv`:

```
        if [[ -n ${useDotnetFromEnv-} ]]; then
            # if dotnet CLI is available, set DOTNET_ROOT based on it. Otherwise set to default .NET runtime
            dotnetRootFlagsArray+=("--suffix" "PATH" ":" "$wrapperPath")
            dotnetRootFlagsArray+=("--run" "$dotnetFromEnvScript")
            if [[ -n $dotnetRuntime ]]; then
                dotnetRootFlagsArray+=("--set-default" "DOTNET_ROOT" "$dotnetRuntime/share/dotnet")
                dotnetRootFlagsArray+=("--suffix" "PATH" ":" "$dotnetRuntime/bin")
            fi
        elif [[ -n $dotnetRuntime ]]; then
            dotnetRootFlagsArray+=("--set" "DOTNET_ROOT" "$dotnetRuntime/share/dotnet")
            dotnetRootFlagsArray+=("--prefix" "PATH" ":" "$dotnetRuntime/bin")
        fi
```

This is mostly used in language servers and similar tools where you want to pair it with the dotnet used in your dev environment.  I'm not sure if that would be a good idea for godot...
