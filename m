From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: Address huge size of nixpkgs repo & `.git/` & how to offset that
Date: Tue, 22 Jul 2025 09:38:37 +0000
Message-ID: <423262.c3101893853@nixpkgs.nixlore.dev>
In-Reply-To: <423262@nixpkgs.nixlore.dev>
References: <423262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423262#issuecomment-3101893853
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This commit is how i set it up using homemanager and it works perfectly](https://github.com/Daholli/nixos-config/commit/bfd684efccc27b23d8f38443c382b15824218545)

```
❯ systemctl status --user git-maintenance@hourly.service
○ git-maintenance@hourly.service - Optimize Git repositories data
     Loaded: loaded (/home/cholli/.config/systemd/user/git-maintenance@.service; static)
     Active: inactive (dead) since Tue 2025-07-22 11:33:09 CEST; 6min ago
 Invocation: aad68a2c4ca54562ad7e12b15708cd35
TriggeredBy: ● git-maintenance@hourly.timer
    Process: 453412 ExecStart=/nix/store/khdq35xh67vw7j7k9y4q9l0svxznhx1b-git-2.50.0/bin/git --exec-path=/nix/store/khdq35xh67vw7j7k9y4q9l0sv>
   Main PID: 453412 (code=exited, status=0/SUCCESS)
   Mem peak: 11.2M
        CPU: 1.137s

Jul 22 11:33:02 yggdrasil systemd[1873]: Starting Optimize Git repositories data...
Jul 22 11:33:09 yggdrasil systemd[1873]: Finished Optimize Git repositories data.
Jul 22 11:33:09 yggdrasil systemd[1873]: git-maintenance@hourly.service: Consumed 1.137s CPU time, 11.2M memory peak.
```
