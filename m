From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix dotnet executables in darwin sandbox
Date: Fri, 23 Feb 2024 05:53:16 +0000
Message-ID: <290684.rc1500235132@nixpkgs.nixlore.dev>
In-Reply-To: <290684.rc1499948444@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev> <290684.rc1499948444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684#discussion_r1500235132
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sign-apphost.nix b/pkgs/development/compilers/dotnet/sign-apphost.nix
> @@ -0,0 +1,10 @@
> [...]
> +, callPackage
> +}:
> +let
> +  sigtool = callPackage ./sigtool.nix {};
> +
> +in substituteAll {
> +  src = ./sign-apphost.proj;
> +  codesign = "${sigtool}/bin/codesign";

I'll take a look.  My instinct is that it would be better to write a wrapper for compatibility, like the one included with `sigtool`.  We currently just replace `/usr/bin/codesign`.  Without the wrapper we'd have to patch this code:

```
            if (_macosCodesign && RuntimeInformation.IsOSPlatform(OSPlatform.OSX) && HostModelUtils.IsCodesignAvailable())
            {
                var (exitCode, stdErr) = HostModelUtils.RunCodesign("-s -", bundlePath);
                if (exitCode != 0)
                {
                    throw new InvalidOperationException($"Failed to codesign '{bundlePath}': {stdErr}");
                }
            }

            return bundlePath;

            // Remove mac code signature if applied before bundling
            static void RemoveCodesignIfNecessary(string bundlePath)
            {
                Debug.Assert(RuntimeInformation.IsOSPlatform(OSPlatform.OSX));
                Debug.Assert(HostModelUtils.IsCodesignAvailable());

                // `codesign -v` returns 0 if app is signed
                if (HostModelUtils.RunCodesign("-v", bundlePath).ExitCode == 0)
                {
                    var (exitCode, stdErr) = HostModelUtils.RunCodesign("--remove-signature", bundlePath);
                    if (exitCode != 0)
                    {
                        throw new InvalidOperationException($"Removing codesign from '{bundlePath}' failed: {stdErr}");
                    }
                }
            }
```
