From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: workDir doesn't work
Date: Thu, 22 Feb 2024 02:29:35 +0000
Message-ID: <289422.c1958547284@nixpkgs.nixlore.dev>
In-Reply-To: <289422@nixpkgs.nixlore.dev>
References: <289422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289422#issuecomment-1958547284
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still having issues, with the module as it appears in `nixos-unstable`:

```nix
    services = {
      github-runners = {
        "${runnerName}" = {
          enable = true;
          url = "https://github.com/colemickens/nixcfg";
          tokenFile = config.sops.secrets."github-runner-token".path;
          replace = true;
          name = runnerName;
          serviceOverrides.StateDirectory = [
            "github-runner/${runnerName}" # module default
          ];
          workDir = "/var/lib/github-runner/${runnerName}"; # TODO: make sure this works
          extraLabels = [ runnerName ];
        };
      };
```

results in:
```
Feb 21 18:29:23 slynux systemd[1]: Starting GitHub Actions runner...
Feb 21 18:29:23 slynux z5gpr3smv6jfmphp4b5x3y679scqjhfy-github-runner-slynux-default-unconfigure.sh[82337]: Config has changed, removing old runner state.
Feb 21 18:29:23 slynux z5gpr3smv6jfmphp4b5x3y679scqjhfy-github-runner-slynux-default-unconfigure.sh[82337]: The old runner will still appear in the GitHub Actions UI. You have to remove it manually.
Feb 21 18:29:23 slynux (igure.sh)[82358]: github-runner-slynux-default.service: Failed to set up mount namespacing: /var/lib/private/github-runner/slynux-default/.current-token: No such file or directory
Feb 21 18:29:23 slynux systemd[1]: github-runner-slynux-default.service: Control process exited, code=exited, status=226/NAMESPACE
Feb 21 18:29:23 slynux systemd[1]: github-runner-slynux-default.service: Failed with result 'exit-code'.
Feb 21 18:29:23 slynux systemd[1]: Failed to start GitHub Actions runner.
```

if I make the inaccessible token path optional in the module, then I get:
```
Feb 21 18:26:28 slynux systemd[1]: Starting GitHub Actions runner...
Feb 21 18:26:28 slynux z5gpr3smv6jfmphp4b5x3y679scqjhfy-github-runner-slynux-default-unconfigure.sh[79165]: Config has changed, removing old runner state.
Feb 21 18:26:28 slynux z5gpr3smv6jfmphp4b5x3y679scqjhfy-github-runner-slynux-default-unconfigure.sh[79165]: The old runner will still appear in the GitHub Actions UI. You have to remove it manually.
Feb 21 18:26:29 slynux systemd[1]: Started GitHub Actions runner.
Feb 21 18:26:29 slynux Runner.Listener[79257]: Unhandled exception. System.IO.IOException: Too many levels of symbolic links : '/var/lib/github-runner/slynux-default/.credentials'
Feb 21 18:26:29 slynux Runner.Listener[79257]:    at Interop.ThrowExceptionForIoErrno(ErrorInfo errorInfo, String path, Boolean isDirectory, Func`2 errorRewriter)
Feb 21 18:26:29 slynux Runner.Listener[79257]:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String path, OpenFlags flags, Int32 mode)
Feb 21 18:26:29 slynux Runner.Listener[79257]:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String fullPath, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize)
Feb 21 18:26:29 slynux Runner.Listener[79257]:    at System.IO.Strategies.OSFileStreamStrategy..ctor(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize)
Feb 21 18:26:29 slynux Runner.Listener[79257]:    at System.IO.Strategies.FileStreamHelpers.ChooseStrategy(FileStream fileStream, String path, FileMode mode, FileAccess access, FileShare share, Int32 bufferSize, FileOptions options, Int64 preallocationSize)
Feb 21 18:26:29 slynux Runner.Listener[79257]:    at System.IO.StreamReader.ValidateArgsAndOpenPath(String path, Encoding encoding, Int32 bufferSize)
Feb 21 18:26:29 slynux Runner.Listener[79257]:    at System.IO.File.InternalReadAllText(String path, Encoding encoding)
Feb 21 18:26:29 slynux Runner.Listener[79257]:    at System.IO.File.ReadAllText(String path, Encoding encoding)
Feb 21 18:26:29 slynux Runner.Listener[79257]:    at GitHub.Runner.Sdk.IOUtil.LoadObject[T](String path, Boolean required) in /build/src/src/Runner.Sdk/Util/IOUtil.cs:line 47
Feb 21 18:26:29 slynux Runner.Listener[79257]:    at GitHub.Runner.Common.HostContext..ctor(String hostType, String logFile) in /build/src/src/Runner.Common/HostContext.cs:line 216
Feb 21 18:26:29 slynux Runner.Listener[79257]:    at GitHub.Runner.Listener.Program.Main(String[] args) in /build/src/src/Runner.Listener/Program.cs:line 20
Feb 21 18:26:29 slynux systemd[1]: github-runner-slynux-default.service: Main process exited, code=dumped, status=6/ABRT
Feb 21 18:26:29 slynux systemd[1]: github-runner-slynux-default.service: Failed with result 'core-dump'.
```
