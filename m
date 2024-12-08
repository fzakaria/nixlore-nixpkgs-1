From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.22.893 -> 0.22.998
Date: Sun, 08 Dec 2024 16:36:52 +0000
Message-ID: <358802.c2526211096@nixpkgs.nixlore.dev>
In-Reply-To: <358802@nixpkgs.nixlore.dev>
References: <358802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358802#issuecomment-2526211096
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build on darwin fails with:

```
       > Test run for /private/tmp/nix-build-jackett-0.22.998.drv-0/source/src/Jackett.Test/bin/Release/net462/osx-x64/Jackett.Test.dll (.NETFramework,Version=v4.6.2)
       > VSTest version 17.11.1 (x64)
       >
       > Starting test execution, please wait...
       > A total of 1 test files matched the specified pattern.
       > System.Net.Sockets.SocketException (13): Permission denied
       >    at System.Net.Sockets.Socket.DoBind(EndPoint endPointSnapshot, SocketAddress socketAddress)
       >    at System.Net.Sockets.Socket.Bind(EndPoint localEP)
       >    at System.Net.Sockets.TcpListener.Start(Int32 backlog)
       >    at Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.SocketServer.Start(String endPoint) in /_/src/Microsoft.TestPlatform.CommunicationUtilities/SocketServer.cs:line 65
       >    at Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.TestRequestSender.InitializeCommunication() in /_/src/Microsoft.TestPlatform.CommunicationUtilities/TestRequestSender.cs:line 168
       >    at Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Client.ProxyOperationManager.SetupChannel(IEnumerable`1 sources, String runSettings) in /_/src/Microsoft.TestPlatform.CrossPlatEngine/Client/ProxyOperationManager.cs:line 204
       >    at Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Client.ProxyExecutionManager.InitializeTestRun(TestRunCriteria testRunCriteria, IInternalTestRunEventsHandler eventHandler) in /_/src/Microsoft.TestPlatform.CrossPlatEngine/Client/ProxyExecutionManager.cs:line 182
       >
       > Test Run Aborted.
```

It fails the same way on master. Probably sandbox related.
