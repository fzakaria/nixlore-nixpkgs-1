From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bazarr: set systemd config KillSignal to SIGINT to fix timeout
Date: Mon, 21 Oct 2024 15:32:34 +0000
Message-ID: <334675.c2427025812@nixpkgs.nixlore.dev>
In-Reply-To: <334675@nixpkgs.nixlore.dev>
References: <334675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334675#issuecomment-2427025812
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the `SuccessExitStatus = "0 156"` makes stopping the service outputting this:
```
○ bazarr.service - bazarr
     Loaded: loaded (/etc/systemd/system/bazarr.service; enabled; preset: ignored)
     Active: inactive (dead) since Mon 2024-10-21 12:31:30 -03; 2s ago
   Duration: 14.904s
 Invocation: 90f2dd38ab0a4bccbd43876a75e3191f
    Process: 71469 ExecStart=/nix/store/zj1s6b3gay3dbn3lfl1nb0lhzxav87cd-start-bazarr (code=exited, status=156)
   Main PID: 71469 (code=exited, status=156)
         IP: 103.9K in, 4.8K out
         IO: 0B read, 652K written
   Mem peak: 169.5M
        CPU: 3.884s

Oct 21 12:31:30 nixos bazarr[71680]: 2024-10-21 12:31:30,048 - root                             (7f06e680e740) :  INFO (central:46) - Bazarr is being shutdown...
Oct 21 12:31:30 nixos bazarr[71494]: Python version greater than 3.11.x is unsupported. Current version is 3.12.5. Keep in mind that even if it works, you're on your own.
Oct 21 12:31:30 nixos bazarr[71494]: Bazarr starting child process with PID 71680...
Oct 21 12:31:30 nixos bazarr[71494]: Handling keyboard interrupt...
Oct 21 12:31:30 nixos bazarr[71494]: Deleting stop file...
Oct 21 12:31:30 nixos bazarr[71494]: Terminating child process with PID 71680
Oct 21 12:31:30 nixos bazarr[71494]: Bazarr exited with status code -100.
Oct 21 12:31:30 nixos systemd[1]: bazarr.service: Deactivated successfully.
Oct 21 12:31:30 nixos systemd[1]: Stopped bazarr.
Oct 21 12:31:30 nixos systemd[1]: bazarr.service: Consumed 3.884s CPU time, 169.5M memory peak, 652K written to disk, 103.9K incoming IP traffic, 4.8K outgoing IP traffic.
```
