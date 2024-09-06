From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix permissions for some collectors
Date: Fri, 06 Sep 2024 12:37:12 +0000
Message-ID: <340073.r2286146711@nixpkgs.nixlore.dev>
In-Reply-To: <340073@nixpkgs.nixlore.dev>
References: <340073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340073#pullrequestreview-2286146711
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I got this to a working state. I tested with `nvme` and `smart` plugins, and I'm getting the data.

  Test results
![image](https://github.com/user-attachments/assets/4d9811e6-332b-4231-974e-d925c2df28be)

You can also test it in CLI using
```shell
 sudo -u netdata <pkg>/libexec/netdata/plugins.d/go.d.plugin --debug --modules=nvme 
```
---

@Izorkin @rhoriguchi could you guys have a look, please? I'm no expert in Linux security, so I would appreciate comments about my implementation.
