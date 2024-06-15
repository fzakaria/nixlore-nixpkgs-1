From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bicep: update script is failing
Date: Sat, 15 Jun 2024 22:30:08 +0000
Message-ID: <319844.c2170949820@nixpkgs.nixlore.dev>
In-Reply-To: <319844@nixpkgs.nixlore.dev>
References: <319844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319844#issuecomment-2170949820
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error looks like a red herring, I see it during successful updates. Seems like a problem with a dependency version in that release. I was able to run it on a newer commit after they bump dependencies. When you run the fetch-deps I see this on that release:
```bash
this derivation will be built:
  /nix/store/4s61qjhdhpwybjhxra8jv97sz409yfhx-fetch-bicep-deps.drv
building '/nix/store/4s61qjhdhpwybjhxra8jv97sz409yfhx-fetch-bicep-deps.drv'...
Will write lockfile to /Users/khaneliman/Documents/GitHub/nixpkgs/pkgs/by-name/bi/bicep/deps.nix
Restoring project...
An issue was encountered verifying workloads. For more information, run "dotnet workload update".
Cannot find a manifest file.
For a list of locations searched, specify the "-d" option before the tool name.
No tools were restored.
cp: cannot stat '/var/folders/z9/w2swfwjj3mb_70jx3bs6mm3m0000gn/T/deps-bicep-CLVJ2J/home/.nuget/packages/*': No such file or directory
  Determining projects to restore...
/private/var/folders/z9/w2swfwjj3mb_70jx3bs6mm3m0000gn/T/deps-bicep-CLVJ2J/src/src/Bicep.Core/Bicep.Core.csproj : error NU1902: Warning As Error: Package 'Azure.Identity' 1.11.2 has a known moderate severity vulnerability, https://github.com/advisories/GHSA-m5vv-6r4h-3vj9 [/private/var/folders/z9/w2swfwjj3mb_70jx3bs6mm3m0000gn/T/deps-bicep-CLVJ2J/src/src/Bicep.Cli/Bicep.Cli.csproj]
  Restored /private/var/folders/z9/w2swfwjj3mb_70jx3bs6mm3m0000gn/T/deps-bicep-CLVJ2J/src/src/Bicep.Decompiler/Bicep.Decompiler.csproj (in 12.95 sec).
  Failed to restore /private/var/folders/z9/w2swfwjj3mb_70jx3bs6mm3m0000gn/T/deps-bicep-CLVJ2J/src/src/Bicep.Core/Bicep.Core.csproj (in 12.95 sec).
  Restored /private/var/folders/z9/w2swfwjj3mb_70jx3bs6mm3m0000gn/T/deps-bicep-CLVJ2J/src/src/Bicep.Cli/Bicep.Cli.csproj (in 15.88 sec).
```
