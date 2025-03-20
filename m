From: "mrfelton" <mrfelton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode csdevkit not able to start
Date: Thu, 20 Mar 2025 12:13:30 +0000
Message-ID: <389351.c2740257408@nixpkgs.nixlore.dev>
In-Reply-To: <389351@nixpkgs.nixlore.dev>
References: <389351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389351#issuecomment-2740257408
X-GitHub-Login: mrfelton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a similar issue:

## With Nix (not working)

Here are the C# Dev Kit logs from when I open my solution **with** the nix env activated (via devenv):
```
Starting Spawn .NET server...
Using legacy dotnet resolution.
Starting opening a solution...
Starting processing the solution file "/Users/tom/workspace/zap-middleware/src/ZapMiddleware.sln" in Dev Kit server...
Using local .NET runtime at "/Users/tom/Library/Application Support/Code/User/globalStorage/ms-dotnettools.vscode-dotnet-runtime/.dotnet/8.0.14~arm64~aspnetcore/dotnet"
Found installed dotnet location "/nix/store/381pjcl0yngb8pj8vv8h6pbqa93qcryi-dotnet-sdk-9.0.200/share/dotnet/dotnet" to load projects.
Project system hosting process will use runtime installed in SDK.
.NET server started and IPC established in 2953ms
Completed Spawn .NET server (3986ms)
Completed processing the solution file "/Users/tom/workspace/zap-middleware/src/ZapMiddleware.sln" in Dev Kit server (4659ms)
Starting restoring NuGet packages...
Selected configuration: <Default>, active configuration: Debug|Any CPU
Completed opening a solution (4671ms)
Starting command: "dotnet" restore /Users/tom/workspace/zap-middleware/src/ZapMiddleware.sln --interactive...
Failed to listen to project initialization status: Error: Activating the "Microsoft.VisualStudio.ProjectSystem.ProjectInitializationStatusService (0.1)" service failed.
```
The solution fails to load, the solution explorer doesn't work, C# dev kit is non functional.

The is the `dotnet --info` from my env with Nix activated:
```
❯ dotnet --info
.NET SDK:
 Version:           9.0.200
 Commit:            90e8b202f2
 Workload version:  9.0.200-manifests.b4a8049f
 MSBuild version:   17.13.8+cbc39bea8

Runtime Environment:
 OS Name:     Mac OS X
 OS Version:  15.3
 OS Platform: Darwin
 RID:         osx-arm64
 Base Path:   /nix/store/381pjcl0yngb8pj8vv8h6pbqa93qcryi-dotnet-sdk-9.0.200/share/dotnet/sdk/9.0.200/

.NET workloads installed:
There are no installed workloads to display.
Configured to use loose manifests when installing new manifests.

Host:
  Version:      9.0.2
  Architecture: arm64
  Commit:       c4e5fd73fe

.NET SDKs installed:
  9.0.200 [/nix/store/381pjcl0yngb8pj8vv8h6pbqa93qcryi-dotnet-sdk-9.0.200/share/dotnet/sdk]

.NET runtimes installed:
  Microsoft.AspNetCore.App 9.0.2 [/nix/store/381pjcl0yngb8pj8vv8h6pbqa93qcryi-dotnet-sdk-9.0.200/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.NETCore.App 9.0.2 [/nix/store/381pjcl0yngb8pj8vv8h6pbqa93qcryi-dotnet-sdk-9.0.200/share/dotnet/shared/Microsoft.NETCore.App]

Other architectures found:
  None

Environment variables:
  DOTNET_ROOT       [/nix/store/xrj592d334qiliigz9w3va671dbc1zfk-dotnet-sdk-wrapped-9.0.200]

global.json file:
  /Users/tom/workspace/zap-middleware/global.json

Learn more:
  https://aka.ms/dotnet/info

Download .NET:
  https://aka.ms/dotnet/download
```
## Without Nix (working fine)

Here are the C# Dev Kit logs from when I open the same solution **without** the nix env activated:
```
Starting Spawn .NET server...
Using legacy dotnet resolution.
Starting opening a solution...
Starting processing the solution file "/Users/tom/workspace/zap-middleware/src/ZapMiddleware.sln" in Dev Kit server...
Using local .NET runtime at "/Users/tom/Library/Application Support/Code/User/globalStorage/ms-dotnettools.vscode-dotnet-runtime/.dotnet/8.0.14~arm64~aspnetcore/dotnet"
Found installed dotnet location "/usr/local/share/dotnet/dotnet" to load projects.
Project system hosting process will use runtime installed in SDK.
.NET server started and IPC established in 1907ms
Completed Spawn .NET server (3546ms)
Completed processing the solution file "/Users/tom/workspace/zap-middleware/src/ZapMiddleware.sln" in Dev Kit server (4076ms)
Starting restoring NuGet packages...
Selected configuration: <Default>, active configuration: Debug|Any CPU
Completed opening a solution (4088ms)
Starting command: "dotnet" restore /Users/tom/workspace/zap-middleware/src/ZapMiddleware.sln --interactive...
Starting Query for all projects...
Completed command: "dotnet" restore /Users/tom/workspace/zap-middleware/src/ZapMiddleware.sln --interactive (81708ms)
Completed restoring NuGet packages (81709ms)
Completed Query for all projects (106412ms)
```
The solution loads fine and C# Dev Kit works properly in VSCode.

The is the `dotnet --info` from my env without Nix activated:
```
❯ dotnet --info
.NET SDK:
 Version:           9.0.202
 Commit:            3a53853c30
 Workload version:  9.0.200-manifests.21502d11
 MSBuild version:   17.13.13+1c2026462

Runtime Environment:
 OS Name:     Mac OS X
 OS Version:  15.3
 OS Platform: Darwin
 RID:         osx-arm64
 Base Path:   /usr/local/share/dotnet/sdk/9.0.202/

.NET workloads installed:
There are no installed workloads to display.
Configured to use loose manifests when installing new manifests.

Host:
  Version:      9.0.3
  Architecture: arm64
  Commit:       831d23e561

.NET SDKs installed:
  9.0.202 [/usr/local/share/dotnet/sdk]

.NET runtimes installed:
  Microsoft.AspNetCore.App 9.0.3 [/usr/local/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.NETCore.App 9.0.3 [/usr/local/share/dotnet/shared/Microsoft.NETCore.App]

Other architectures found:
  None

Environment variables:
  Not set

global.json file:
  /Users/tom/workspace/zap-middleware/global.json

Learn more:
  https://aka.ms/dotnet/info

Download .NET:
  https://aka.ms/dotnet/download
```
