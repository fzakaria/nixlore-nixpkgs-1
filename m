From: "thomasfire" <thomasfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network: make network setup service do not depend on udev, and fix typo with greTunnels
Date: Fri, 17 Jan 2025 03:51:00 +0000
Message-ID: <373931.c2597377376@nixpkgs.nixlore.dev>
In-Reply-To: <373931@nixpkgs.nixlore.dev>
References: <373931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373931#issuecomment-2597377376
X-GitHub-Login: thomasfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is systemd dependency graph for the network before the patch:
![dep-graph-before-N](https://github.com/user-attachments/assets/1e7ce257-12a6-4dde-a3b8-a7e6b059bda5)

Here is after:
![dep-graph-after](https://github.com/user-attachments/assets/7e005fd2-3d7a-4361-9c50-4d9f42ede728)

Here is command I used to generate it
```   
sudo systemd-analyze dot "*network*" | dot -Tsvg > graph.svg
Color legend: black     = Requires
                 dark blue = Requisite
                 gold      = BindsTo
                 dark grey = Wants
                 red       = Conflicts
                 green     = After
```

So judging from such graphs, it doesn't seem to be directly a systemd bug, but rather an ordering issue.
