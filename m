From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Mon, 01 Jan 2024 02:06:56 +0000
Message-ID: <271342.c1873105515@nixpkgs.nixlore.dev>
In-Reply-To: <271342@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#issuecomment-1873105515
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please bring this merge through. Undervolting capabilities for the 7840HS in a notebook is quite the last thing for nixos being the optimal setup for the notebook.
> 
> update: Just for clarification: as far as i understand, the ryzen_smu module is the missing piece to get ryzenadj working to undervolt the chip, right? At least, when i run `sudo ryzenadj -i` i get the following printout:
> 
> ```
> CPU Family: Phoenix
> SMU BIOS Interface Version: 12
> Version: v0.14.0 
> failed to get /sys/kernel/ryzen_smu_drv/pm_table: No such file or directory
> failed to map /dev/mem: Operation not permitted
> If you don't want to change your memory access policy, you need a kernel module for this task.
> We do support usage of this kernel module https://gitlab.com/leogx9r/ryzen_smu
> Unable to get memory access
> Unable to init power metric table: -5, this does not affect adjustments because it is only needed for monitoring.
> ```

Thanks @cguentherTUChemnitz, I can't use RyzenAdj and I missed that comment when I glanced at the RyzenAdj codebase.

It does look like RyzenAdj can use ryzen_smu. 

Once this PR is merged, it would be worth opening an issue to ask the RyzenAdj maintainer to enable ryzen_smu.
