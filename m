From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Thu, 07 Mar 2024 02:51:03 +0000
Message-ID: <282401.c1982241657@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#issuecomment-1982241657
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc: I was able to reproduce the file limit bug that you were originally trying to address and root cause the problem!

It turns out that the problem is caused by an old (pre-2.5) installation of multi-user Nix.  In Nix 2.5 the file limit was raised for the `nix-daemon` to 4096 by https://github.com/NixOS/nix/pull/5726 (and then later further raised to 1048576 in Nix 2.13 by https://github.com/NixOS/nix/pull/6645).

The easiest way to verify the presence or absence of the problem is to check the `/Library/LaunchDaemons/org.nixos.nix-daemon.plist` file and to see if there is something increasing the file limit like this:
```
    <key>SoftResourceLimits</key>
    <dict>
      <key>NumberOfFiles</key>
      <integer>4096</integer>
    </dict>
```
If that's present then it means you're likely unaffected by this bug.  However, if that's absent (typically because Nix was originally installed at version older than 2.5) then you're probably going to be affected by that bug.

If anyone is reading this and wondering how to fix the problem, the solution is to edit `/Library/LaunchDaemons/org.nixos.nix-daemon.plist` to match https://github.com/NixOS/nix/blob/master/misc/launchd/org.nixos.nix-daemon.plist.in and then restart the `nix-daemon`:
```ShellSession
$ sudo launchctl kickstart -k system/org.nixos.nix-daemon
```
