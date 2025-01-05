From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule: Cannot build ILAsm projects: Package runtime.linux-x64.microsoft.netcore.ilasm\x.x.x was not restored
Date: Sun, 05 Jan 2025 02:29:30 +0000
Message-ID: <370754.c2571475814@nixpkgs.nixlore.dev>
In-Reply-To: <370754@nixpkgs.nixlore.dev>
References: <370754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370754#issuecomment-2571475814
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix the restore error I had to set `linkNugetPackages = true` in the derivation attributes.  This is because the IL SDK does:
```
      <_IlasmPackageReference NativePath="$(NuGetPackageRoot)\%(Identity)\%(Version)\runtimes\$(MicrosoftNetCoreIlasmPackageRuntimeId)\native" />
```
which isn't compatible with package fallback paths.  I tried `Microsoft.NET.Sdk.IL/8.0.0` and it's still a problem there.  Nothing should assume packages live in `NuGetPackageRoot`.  It should instead be using the nuget generated properties to find it.  We have a couple of other things with similar problems in nixpkgs, which you can see if you search for `linkNugetPackages`.

Then to make publish work I had to add:
```
<DebugType>None</DebugType>
```
to the project file, so it doesn't try to copy the non-existent .pdb.  Maybe there's a way to make it generate a .pdb instead?

It also appears that this is no longer needed with version 8 of the SDK:
```
<ProduceReferenceAssembly>false</ProduceReferenceAssembly>
```
Hopefully that works for you.
