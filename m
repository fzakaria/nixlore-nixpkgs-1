From: "diadatp" <diadatp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: AssetRipper
Date: Sat, 13 Jul 2024 23:18:42 +0000
Message-ID: <297634.c2227135211@nixpkgs.nixlore.dev>
In-Reply-To: <297634@nixpkgs.nixlore.dev>
References: <297634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297634#issuecomment-2227135211
X-GitHub-Login: diadatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have written a derivation that allowed me to use the program to successfully extract assets.

Some notes:

- I have included a patch to change the logging location as the default location is in the read only nix store. Upstream issue needs to be filed as this is only a temporary hack.
- I have disabled AoT compilation which seems to be fixed by [#309409](https://github.com/NixOS/nixpkgs/pull/309409). I have not verified the fix.
- I added pkgs.dbus.lib to buildInputs as it was required by libnfd.so.
- libnfd.so needed patching to find dbus.lib which is why I have used autoPatchelfHook. But the hook tries to patch other executables which fails. I have worked around this by asking it to ignore all missing dependencies.
- deps.nix was generated using the procedure listed in the reference manual.

@UlyssesZh Can you verify if this works for you?
```
{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; }
, lib ? pkgs.lib
, buildDotnetModule ? pkgs.buildDotnetModule
, fetchFromGitHub ? pkgs.fetchFromGitHub
}:

buildDotnetModule rec {

  pname = "AssetRipper";

  version = "1.0.18";

  src = fetchFromGitHub {
    owner = "AssetRipper";
    repo = pname;
    rev = "${version}";
    hash = "sha256-kTYszFsGchRXED7pCn8D2RlN+7IwAhtKZycXXDoMkOA=";
  };

  patches = [
    (pkgs.writeText "assertripper.patch"
      ''
        diff --git a/Source/AssetRipper.IO.Files/Utils/TemporaryFileStorage.cs b/Source/AssetRipper.IO.Files/Utils/TemporaryFileStorage.cs
        index e5b8a41..1348dc5 100644
        --- a/Source/AssetRipper.IO.Files/Utils/TemporaryFileStorage.cs
        +++ b/Source/AssetRipper.IO.Files/Utils/TemporaryFileStorage.cs
        @@ -2,7 +2,7 @@
 
         public static class TemporaryFileStorage
         {
        -	private static string ExecutingDirectory => AppContext.BaseDirectory;
        +	private static string ExecutingDirectory => System.Environment.CurrentDirectory;
 
         	public static string LocalTemporaryDirectory { get; } = Path.Combine(ExecutingDirectory, "temp", GetRandomString()[0..4]);
 
        diff --git a/Source/AssetRipper.Import/Utils/ExecutingDirectory.cs b/Source/AssetRipper.Import/Utils/ExecutingDirectory.cs
        index 9a510a0..d15b81e 100644
        --- a/Source/AssetRipper.Import/Utils/ExecutingDirectory.cs
        +++ b/Source/AssetRipper.Import/Utils/ExecutingDirectory.cs
        @@ -4,7 +4,7 @@
         	{
         		static ExecutingDirectory()
         		{
        -			Info = new DirectoryInfo(AppContext.BaseDirectory);
        +			Info = new DirectoryInfo(System.Environment.CurrentDirectory);
         		}
 
         		public static DirectoryInfo Info { get; }
      '')
  ];

  nativeBuildInputs = [
    pkgs.autoPatchelfHook
  ];

  autoPatchelfIgnoreMissingDeps = [ "*" ];

  buildInputs = [
    pkgs.dbus.lib
  ];

  projectFile = "./Source/AssetRipper.GUI.Free/AssetRipper.GUI.Free.csproj";

  dotnetInstallFlags = [ "-p:PublishAot=false" ];

  nugetDeps = ./deps.nix;

  executables = [ "AssetRipper.GUI.Free" ];

  dotnet-sdk = pkgs.dotnetCorePackages.sdk_8_0;
  dotnet-runtime = pkgs.dotnetCorePackages.dotnet_8.aspnetcore;
}
```
