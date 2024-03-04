From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roon-server cannot be connected to, missing binaries
Date: Mon, 04 Mar 2024 15:55:28 +0000
Message-ID: <293282.c1976904885@nixpkgs.nixlore.dev>
In-Reply-To: <293282@nixpkgs.nixlore.dev>
References: <293282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293282#issuecomment-1976904885
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok.. so I figured this would be an easy one to submit a PR for..

I started out by adding
```
  systemd.services.roon-server = {
...snip...
    path = with pkgs; [
      gnutar
      lbzip2
    ];
...snip...
```
(I found out `lbzip2` was needed after just adding `gnutar`).

However now it won't start because of another error:
```
03/04 16:51:25 Error: [appupdater] While installing update: System.ComponentModel.Win32Exception (2): An error occurred trying to start process '/tmp/7c3b03d9-6907-4f59-83b8-3d43ff8f6c1b/RoonServer/start.sh' with working directory '/nix/store/2fv65fcvdwj486d2fd9yfmxg0yysvgny-roon-server-2.0-1272/Appliance'. No such file or directory
   at System.Diagnostics.Process.ForkAndExecProcess(ProcessStartInfo startInfo, String resolvedFilename, String[] argv, String[] envp, String cwd, Boolean setCredentials, UInt32 userId, UInt32 groupId, UInt32[] groups, Int32& stdinFd, Int32& stdoutFd, Int32& stderrFd, Boolean usesTerminal, Boolean throwOnNoExec)
   at System.Diagnostics.Process.StartCore(ProcessStartInfo startInfo)
   at System.Diagnostics.Process.Start()
   at Base.DotNetChildProcess.StartImp(String filename)
   at Base.ChildProcessBase.Start()
   at Base.ChildProcess.Start()
   at Sooloos.Updater.<>c__DisplayClass42_0.<InstallUpdate>b__0(Object <p0>)
```
Edit:
That tmp file doesn't exist, but that could be because it was cleaned up when the process exited. The working directory definitely exists.

I managed to intercept the bzip2 file it was trying to unpack and run the `start.sh` script from, and the `start.sh` file does exist at the expected location in `/tmp`.

I  expect the "No such file or directory" is because of the `#!/bin/bash` at the top of that `start.sh` file.

Edit 2: It occurs to me that this might be expected behavior on NixOS if we don't want roon-server to update itself?
