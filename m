From: "lzszt" <lzszt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Sun, 19 Jan 2025 08:12:55 +0000
Message-ID: <368427.c2600751724@nixpkgs.nixlore.dev>
In-Reply-To: <368427@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#issuecomment-2600751724
X-GitHub-Login: lzszt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build works for me, but I get the following error when running grayjay.

Log output
```
CEF:Searching for dotcefnative, search paths:
CEF: - /nix/store/q1gw4lh12i35c6z9m2dxmz43782asmx5-grayjay-3/lib/grayjay/cef/dotcefnative
CEF: - /nix/store/q1gw4lh12i35c6z9m2dxmz43782asmx5-grayjay-3/lib/grayjay/dotcefnative
CEF:Working directory '/nix/store/q1gw4lh12i35c6z9m2dxmz43782asmx5-grayjay-3/lib/grayjay/cef'.
CEF:CEF exe path '/nix/store/q1gw4lh12i35c6z9m2dxmz43782asmx5-grayjay-3/lib/grayjay/cef/dotcefnative'.
--change-stack-guard-on-fork=disable --disable-chrome-runtime --parent-to-child 115 --child-to-parent 118 --disable-web-security --use-views 
Program:Main: Starting DotCefProcess finished (10ms)
Program:Main: Starting window.
Receive loop started.
CEF:Could not start dynamically linked executable: /nix/store/q1gw4lh12i35c6z9m2dxmz43782asmx5-grayjay-3/lib/grayjay/cef/dotcefnative
CEF:NixOS cannot run dynamically linked executables intended for generic
CEF:linux environments out of the box. For more information, see:
CEF:https://nix.dev/permalink/stub-ld
GrayjayServer:RunServerAsync: Called with (proxyUrl = ).
Receive loop stopped.
Unhandled exception. System.AggregateException: One or more errors occurred. (Broken pipe)
 ---> System.IO.IOException: Broken pipe
 ---> System.Net.Sockets.SocketException (32): Broken pipe
   at System.Net.Sockets.Socket.AwaitableSocketAsyncEventArgs.CreateException(SocketError error, Boolean forAsyncThrow)
   at System.Net.Sockets.Socket.AwaitableSocketAsyncEventArgs.SendAsync(Socket socket, CancellationToken cancellationToken)
   at System.Net.Sockets.Socket.SendAsync(ReadOnlyMemory`1 buffer, SocketFlags socketFlags, CancellationToken cancellationToken)
   at System.IO.Pipes.PipeStream.WriteAsyncCore(ReadOnlyMemory`1 source, CancellationToken cancellationToken)
   at System.Runtime.CompilerServices.AsyncMethodBuilderCore.Start[TStateMachine](TStateMachine& stateMachine)
   at System.IO.Pipes.PipeStream.WriteAsyncCore(ReadOnlyMemory`1 source, CancellationToken cancellationToken)
   at System.IO.Pipes.PipeStream.WriteAsync(Byte[] buffer, Int32 offset, Int32 count, CancellationToken cancellationToken)
   at DotCef.DotCefProcess.CallAsync(OpcodeController opcode, Byte[] body, Int32 offset, Int32 size, CancellationToken cancellationToken)
   at System.Runtime.CompilerServices.AsyncMethodBuilderCore.Start[TStateMachine](TStateMachine& stateMachine)
   at DotCef.DotCefProcess.CallAsync(OpcodeController opcode, Byte[] body, Int32 offset, Int32 size, CancellationToken cancellationToken)
   at DotCef.DotCefProcess.CreateWindowAsync(String url, Int32 minimumWidth, Int32 minimumHeight, Int32 preferredWidth, Int32 preferredHeight, Boolean fullscreen, Boolean contextMenuEnable, Boolean shown, Boolean developerToolsEnabled, Boolean resizable, Boolean frameless, Boolean centered, Boolean proxyRequests, Boolean logConsole, Func`3 requestProxy, Boolean modifyRequests, Func`3 requestModifier, Boolean modifyRequestBody, String title, String iconPath, CancellationToken cancellationToken)
   at System.Runtime.CompilerServices.AsyncMethodBuilderCore.Start[TStateMachine](TStateMachine& stateMachine)
   at DotCef.DotCefProcess.CreateWindowAsync(String url, Int32 minimumWidth, Int32 minimumHeight, Int32 preferredWidth, Int32 preferredHeight, Boolean fullscreen, Boolean contextMenuEnable, Boolean shown, Boolean developerToolsEnabled, Boolean resizable, Boolean frameless, Boolean centered, Boolean proxyRequests, Boolean logConsole, Func`3 requestProxy, Boolean modifyRequests, Func`3 requestModifier, Boolean modifyRequestBody, String title, String iconPath, CancellationToken cancellationToken)
   at Grayjay.Desktop.Program.Main(String[] args)
   at System.Runtime.CompilerServices.AsyncMethodBuilderCore.Start[TStateMachine](TStateMachine& stateMachine)
   at Grayjay.Desktop.Program.Main(String[] args)
   at Grayjay.Desktop.Program.<Main>(String[] args)
--- End of stack trace from previous location ---
   at System.IO.Pipes.PipeStream.WriteAsyncCore(ReadOnlyMemory`1 source, CancellationToken cancellationToken)
   --- End of inner exception stack trace ---
   at System.IO.Pipes.PipeStream.WriteAsyncCore(ReadOnlyMemory`1 source, CancellationToken cancellationToken)
   at DotCef.DotCefProcess.CallAsync(OpcodeController opcode, Byte[] body, Int32 offset, Int32 size, CancellationToken cancellationToken)
   at DotCef.DotCefProcess.CreateWindowAsync(String url, Int32 minimumWidth, Int32 minimumHeight, Int32 preferredWidth, Int32 preferredHeight, Boolean fullscreen, Boolean contextMenuEnable, Boolean shown, Boolean developerToolsEnabled, Boolean resizable, Boolean frameless, Boolean centered, Boolean proxyRequests, Boolean logConsole, Func`3 requestProxy, Boolean modifyRequests, Func`3 requestModifier, Boolean modifyRequestBody, String title, String iconPath, CancellationToken cancellationToken)
   --- End of inner exception stack trace ---
   at System.Threading.Tasks.Task.ThrowIfExceptional(Boolean includeTaskCanceledExceptions)
   at System.Threading.Tasks.Task`1.GetResultCore(Boolean waitCompletionNotification)
   at Grayjay.Desktop.Program.Main(String[] args)
   at Grayjay.Desktop.Program.<Main>(String[] args)
   ```
