From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grayjay: fails to launch when used by multiple users
Date: Wed, 11 Jun 2025 12:32:49 +0000
Message-ID: <415842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415842
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When using the `grayjay` desktop package with multiple Linux users, I find that I can launch `Grayjay` with one user just fine, but then the application crashes when another user tries to launch it. My use case for having two users is a Work and Personal user, which is a common setup.

This appears to be due to the wrapper script creating a file at `/tmp/grayjay-launcher` that is owned by one user:

```
➜ ls -al /tmp/grayjay-launch
-rw-r--r-- 1 work users 7 Jun 11 13:25 /tmp/grayjay-launch
```

such that the other user (called `user` in my setup) does not have the permission to execute. The contents of `/tmp/grayjay-launch` on my system are:

```
Grayjay
```

Fixing this may be as easy as allowing other users in the same group to read and execute this file.

### Steps to reproduce

- Have at least two users on the system.
- Launch grayjay on both of them.
- Find that grayjay will crash on startup for the second user.

### Expected behaviour

Grayjay Desktop can be used by multiple desktop users without issue

### Screenshots

_No response_

### Relevant log output

```console
➜ Grayjay
Directories:AppContext.BaseDirectory: /nix/store/lfmcswiwpn65pqvzhvr14w7cr1ihp6n1-grayjay-5/lib/grayjay/
Directories:Base Directory: /home/user/.local/share/Grayjay
Directories:Temporary Directory: /home/user/.local/share/Grayjay/temp_files
Directories:Log file path: /home/user/.local/share/Grayjay/log.txt
ManagedThreadPool:New threadpool created (16)
ManagedThreadPool:New threadpool created (4)
T:PortFile path: /home/user/.local/share/Grayjay/port
T:StartingUpFile path: /home/user/.local/share/Grayjay/starting
T:Found StartingUpFile, waiting for PortFile and process
T:No PortFile after waiting, killing any lingering (stuck) process
T:Created StartingUpFile, removed PortFile
T:Unhandled exception occurred: System.UnauthorizedAccessException: Access to the path '/nix/store/lfmcswiwpn65pqvzhvr14w7cr1ihp6n1-grayjay-5/lib/grayjay/launch' is denied.
 ---> System.IO.IOException: Permission denied
   --- End of inner exception stack trace ---
   at Interop.ThrowExceptionForIoErrno(ErrorInfo errorInfo, String path, Boolean isDirError)
   at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String path, OpenFlags flags, Int32 mode, Boolean failForSymlink, Boolean& wasSymlink, Func`4 createOpenException)
   at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String fullPath, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, UnixFileMode openPermissions, Int64& fileLength, UnixFileMode& filePermissions, Boolean failForSymlink, Boolean& wasSymlink, Func`4 createOpenException)
   at System.IO.File.OpenHandle(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize)
   at System.IO.File.WriteToFile(String path, FileMode mode, String contents, Encoding encoding)
   at Grayjay.Desktop.Program.EntryPoint(String[] args)
   at Grayjay.Desktop.Program.Main(String[] args)
```

Note that `/nix/store/lfmcswiwpn65pqvzhvr14w7cr1ihp6n1-grayjay-5/lib/grayjay/launch` is a symlink to `/tmp/grayjay-launch`:

```
➜ ls -al /nix/store/lfmcswiwpn65pqvzhvr14w7cr1ihp6n1-grayjay-5/lib/grayjay/launch
lrwxrwxrwx 2 root root 19 Jan  1  1970 /nix/store/lfmcswiwpn65pqvzhvr14w7cr1ihp6n1-grayjay-5/lib/grayjay/launch -> /tmp/grayjay-launch
```

### Additional context

I've noticed that this file may not be deleted when grayjay is closed on one user, meaning that the other user cannot open grayjay even after the first user closes it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.20250609.88331c1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/1148rpggkwng15isy82ikww5kbxk8dl6-source`

### Notify maintainers

@samfundev 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415842
