From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Tue, 03 Jun 2025 22:30:37 +0000
Message-ID: <361571.c2937462851@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2937462851
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @williamvds I just noticed that that `pihole-ftl-log-deleter` service is not working:
> 
> ```
> Jun 02 11:14:43 vulcan systemd[1]: Starting Pi-hole FTL DNS query log deleter...
> Jun 02 11:14:43 vulcan pihole-ftl-log-deleter-start[2291606]: Deleting query logs older than 90 days
> Jun 02 11:14:43 vulcan pihole-ftl-log-deleter-start[2291607]: 0
> Jun 02 11:14:43 vulcan pihole-ftl-log-deleter-start[2291606]: Reloading pihole-FTL
> Jun 02 11:14:43 vulcan systemctl[2291608]: Failed to reload pihole-ftl.service: Interactive authentication required.
> Jun 02 11:14:43 vulcan systemctl[2291608]: See system logs and 'systemctl status pihole-ftl.service' for details.
> Jun 02 11:14:43 vulcan systemd[1]: pihole-ftl-log-deleter.service: Main process exited, code=exited, status=1/FAILURE
> Jun 02 11:14:43 vulcan systemd[1]: pihole-ftl-log-deleter.service: Failed with result 'exit-code'.
> Jun 02 11:14:43 vulcan systemd[1]: Failed to start Pi-hole FTL DNS query log deleter.
> ```

Fixed, removed the restart. I really don't see why it's needed (anymore)

```
Jun 03 22:22:21 vm pihole-ftl-log-deleter-start[1005]: Deleting query logs older than 0 days
Jun 03 22:22:21 vm pihole-ftl-log-deleter-start[1007]: 31
Jun 03 22:22:21 vm systemd[1]: pihole-ftl-log-deleter.service: Deactivated successfully.
```
