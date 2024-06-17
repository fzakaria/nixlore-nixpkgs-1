From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix structured attributes support
Date: Mon, 17 Jun 2024 12:37:17 +0000
Message-ID: <313005.c2173287537@nixpkgs.nixlore.dev>
In-Reply-To: <313005@nixpkgs.nixlore.dev>
References: <313005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313005#issuecomment-2173287537
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 313005` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- pablodraw

  3 packages failed to build:

- azure-functions-core-tools
- certdump
- marksman

  36 packages built:

- ArchiSteamFarm
- avalonia-ilspy
- bicep
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- depotdownloader
- dotnet-outdated
- famistudio
- fantomas
- formula
- fsautocomplete
- garnet
- git-credential-manager
- github-runner
- gitversion
- ilspycmd
- jackett
- jellyfin
- knossosnet
- libation
- lubelogger
- msbuild
- nbxplorer
- netcoredbg
- omnisharp-roslyn
- openutau
- roslyn
- roslyn-ls
- tests.dotnet.structured-attrs.no-structured-attrs
- torrentstream

EDIT:

`azure-functions-core-tools` failed due to `sandbox-exec: pattern serialization length 68938 exceeds maximum (65535)`

`certdump` failed due to `error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'osx-arm64'. [/private/tmp/nix-build-certdump-unstable-2023-07-12.drv-0/source/CertDump/CertDump.csproj]`

`marksman` failed due to:
```console
Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
System.Net.Sockets.SocketException (13): Permission denied
   at System.Net.Sockets.Socket.DoBind(EndPoint endPointSnapshot, SocketAddress socketAddress)
   at System.Net.Sockets.Socket.Bind(EndPoint localEP)
   at System.Net.Sockets.TcpListener.Start(Int32 backlog)
   at Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.SocketServer.Start(String endPoint) in /_/src/Microsoft.TestPlatform.CommunicationUtilities/SocketServer.cs:line 65
   at Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.TestRequestSender.InitializeCommunication() in /_/src/Microsoft.TestPlatform.CommunicationUtilities/TestRequestSender.cs:line 168
   at Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Client.ProxyOperationManager.SetupChannel(IEnumerable`1 sources, String runSettings) in /_/src/Microsoft.TestPlatform.CrossPlatEngine/Client/ProxyOperationManager.cs:line 204
   at Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Client.ProxyExecutionManager.InitializeTestRun(TestRunCriteria testRunCriteria, IInternalTestRunEventsHandler eventHandler) in /_/src/Microsoft.TestPlatform.CrossPlatEngine/Client/ProxyExecutionManager.cs:line 182

Test Run Aborted.
```
