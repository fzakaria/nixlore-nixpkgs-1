From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bazarr: set systemd config KillSignal to SIGINT to fix timeout
Date: Mon, 21 Oct 2024 15:30:04 +0000
Message-ID: <334675.c2427018874@nixpkgs.nixlore.dev>
In-Reply-To: <334675@nixpkgs.nixlore.dev>
References: <334675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334675#issuecomment-2427018874
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Killing with SIGINT causes the process to exit with code `156`. I _think_ you need to add it to `SuccessExitStatus=`

I think you're right, after stopping the service this is the status I get:
```
× bazarr.service - bazarr
     Loaded: loaded (/etc/systemd/system/bazarr.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Mon 2024-10-21 12:29:04 -03; 1s ago
   Duration: 1h 52min 12.418s
 Invocation: 1d842b73c85240698e6cfc9c74683b0a
    Process: 1586 ExecStart=/nix/store/zj1s6b3gay3dbn3lfl1nb0lhzxav87cd-start-bazarr (code=exited, status=156)
   Main PID: 1586 (code=exited, status=156)
         IP: 0B in, 0B out
         IO: 156.9M read, 404K written
   Mem peak: 254.4M
        CPU: 9.131s

Oct 21 12:29:04 nixos bazarr[1677]: Python version greater than 3.11.x is unsupported. Current version is 3.12.5. Keep in mind that even if i>
Oct 21 12:29:04 nixos bazarr[1677]: Bazarr starting child process with PID 2314...
Oct 21 12:29:04 nixos bazarr[1677]: Handling keyboard interrupt...
Oct 21 12:29:04 nixos bazarr[1677]: Deleting stop file...
Oct 21 12:29:04 nixos bazarr[1677]: Terminating child process with PID 2314
Oct 21 12:29:04 nixos bazarr[1677]: Bazarr exited with status code -100.
Oct 21 12:29:04 nixos systemd[1]: bazarr.service: Main process exited, code=exited, status=156/n/a
Oct 21 12:29:04 nixos systemd[1]: bazarr.service: Failed with result 'exit-code'.
Oct 21 12:29:04 nixos systemd[1]: Stopped bazarr.
Oct 21 12:29:04 nixos systemd[1]: bazarr.service: Consumed 9.131s CPU time, 254.4M memory peak, 156.9M read from disk, 404K written to disk.
```
