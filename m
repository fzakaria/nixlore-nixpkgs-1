From: "Electrostasy" <Electrostasy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Grayjay Desktop
Date: Mon, 23 Dec 2024 15:54:51 +0000
Message-ID: <366543.c2559943107@nixpkgs.nixlore.dev>
In-Reply-To: <366543@nixpkgs.nixlore.dev>
References: <366543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366543#issuecomment-2559943107
X-GitHub-Login: Electrostasy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Per upstream, as of version 3 if we remove Grayjay.Desktop.CEF/Portable prior to compilation, the package should write out to a directory in $HOME instead of writing to the working directory.

Yes, it seems to write to the user directory now. However, it seems CEF still sets `$out/lib/grayjay/cef` as its working directory, and fails:
```
Directories:Base Directory: /home/electro/Grayjay
Directories:Temporary Directory: /home/electro/Grayjay/temp_files
Directories:Log file path: /home/electro/Grayjay/log.txt
T:PortFile path: /home/electro/Grayjay/port
T:StartingUpFile path: /home/electro/Grayjay/starting
T:Found StartingUpFile, waiting for PortFile and process
T:No PortFile after waiting, killing any lingering (stuck) process
T:Created StartingUpFile, removed PortFile
Program:Main: StateApp.Startup
StateApp:Startup: Initializing PluginEncryptionProvider
StateApp:Startup: Initializing DatabaseConnection
StateApp:Startup: Ensuring Table DBSubscriptionCache
StateApp:Startup: Ensuring Table DBHistory
StateApp:Startup: Initializing Download Cycle
StateDownloads:Started downloading cycle
StateDownloads:Ended downloading cycle
Program:Main: StateApp.Startup finished (67ms)
Program:Extra args: 
Program:Main: Starting DotCefProcess
CEF:Searching for dotcefnative, search paths:
CEF: - /nix/store/j3mn7cz41cs3pk0n9w0j17hslqq54qpr-grayjay-3/lib/grayjay/cef/dotcefnative
CEF: - /nix/store/j3mn7cz41cs3pk0n9w0j17hslqq54qpr-grayjay-3/lib/grayjay/dotcefnative
CEF: - /home/electro/dotcefnative
CEF: - /home/electro/cef/dotcefnative
CEF:Working directory '/nix/store/j3mn7cz41cs3pk0n9w0j17hslqq54qpr-grayjay-3/lib/grayjay/cef'.
CEF:CEF exe path '/nix/store/j3mn7cz41cs3pk0n9w0j17hslqq54qpr-grayjay-3/lib/grayjay/cef/dotcefnative'.
--change-stack-guard-on-fork=disable --disable-chrome-runtime --parent-to-child 111 --child-to-parent 114 --disable-web-security --use-views 
Unhandled exception. System.ComponentModel.Win32Exception (13): An error occurred trying to start process '/nix/store/j3mn7cz41cs3pk0n9w0j17hslqq54qpr-grayjay-3/lib/grayjay/cef/dotcefnative' with working directory '/nix/store/j3mn7cz41cs3pk0n9w0j17hslqq54qpr-grayjay-3/lib/grayjay/cef'. Permission denied
   at System.Diagnostics.Process.ForkAndExecProcess(ProcessStartInfo startInfo, String resolvedFilename, String[] argv, String[] envp, String cwd, Boolean setCredentials, UInt32 userId, UInt32 groupId, UInt32[] groups, Int32& stdinFd, Int32& stdoutFd, Int32& stderrFd, Boolean usesTerminal, Boolean throwOnNoExec)
   at System.Diagnostics.Process.StartCore(ProcessStartInfo startInfo)
   at DotCef.DotCefProcess.Start(String args)
   at Grayjay.Desktop.Program.Main(String[] args)
   at Grayjay.Desktop.Program.<Main>(String[] args)
fish: Job 1, './result/bin/Grayjay' terminated by signal SIGABRT (Abort)
```
I'm not sure where to go from here, maybe I'll dig around the source some more. I see [here](https://gitlab.futo.org/videostreaming/Grayjay.Desktop/-/blob/c6786a685a17b2f01d213e18fa0a9942d5cc6d87/Grayjay.Desktop.CEF/Program.cs#L276) that this should be where CEF is first invoked from presumably their [wrapper library](https://gitlab.futo.org/videostreaming/JustCef/-/blob/56f844fee7b8d26becbf94d4701e40ba7cd280d5/DotCefProcess.cs#L233), which is where the working directory is set. Might be patchable.
