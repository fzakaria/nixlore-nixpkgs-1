From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llef: init at unstable-2023-10-18
Date: Fri, 12 Jan 2024 19:42:32 +0000
Message-ID: <261840.c1889855670@nixpkgs.nixlore.dev>
In-Reply-To: <261840@nixpkgs.nixlore.dev>
References: <261840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261840#issuecomment-1889855670
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, we already do exactly that - set the system debugserver flag, it's simply that lldb can't find it because it's not in path nor can it find the support directory since it's not located along with Xcode (logs from lldb when I try to launch a process without explicitly specifying the debugserver path):
```
 HostInfoMacOSX::ComputeSupportExeDirectory(): failed to find support directory
 support exe dir -> `(empty)`
 Process::SetExitStatus (status=-1 (0xffffffff), description="unable to locate debugserver")
```
