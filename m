From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: Address huge size of nixpkgs repo & `.git/` & how to offset that
Date: Mon, 21 Jul 2025 13:30:58 +0000
Message-ID: <423262.c3096805168@nixpkgs.nixlore.dev>
In-Reply-To: <423262@nixpkgs.nixlore.dev>
References: <423262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423262#issuecomment-3096805168
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not set it up declaratively, since I also cloned imperatively, then it is as simple as writing `git maintenance start` once in the nixpkgs repo

and you need 
```nix
 programs.git = {
      enable = true;
      ......
      extraConfig = {
        maintenance = {
          repo = [
            "${user.home}/projects/nixpkgs"
            "${user.home}/projects/config"
          ];
          strategy = "incremental";
        };
```
```
❯ systemctl --user list-timers
NEXT                           LEFT LAST                            PASSED UNIT                         ACTIVATES                     
Mon 2025-07-21 16:14:00 CEST  15min Mon 2025-07-21 15:41:14 CEST 17min ago git-maintenance@hourly.timer git-maintenance@hourly.service
Tue 2025-07-22 00:14:00 CEST     8h Mon 2025-07-21 15:34:35 CEST 23min ago git-maintenance@daily.timer  git-maintenance@daily.service
Mon 2025-07-28 00:14:00 CEST 6 days Mon 2025-07-21 09:08:25 CEST         - git-maintenance@weekly.timer git-maintenance@weekly.service
```

I am using exclusively ssh and I also know that maintenance is running since 1password will ask me to authenticate when I restart my PC
