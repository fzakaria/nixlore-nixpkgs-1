From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Mon, 02 Jun 2025 18:17:22 +0000
Message-ID: <361571.c2931912350@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2931912350
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@williamvds I just noticed that that `pihole-ftl-log-deleter` service is not working:
```
Jun 02 11:14:43 vulcan systemd[1]: Starting Pi-hole FTL DNS query log deleter...
Jun 02 11:14:43 vulcan pihole-ftl-log-deleter-start[2291606]: Deleting query logs older than 90 days
Jun 02 11:14:43 vulcan pihole-ftl-log-deleter-start[2291607]: 0
Jun 02 11:14:43 vulcan pihole-ftl-log-deleter-start[2291606]: Reloading pihole-FTL
Jun 02 11:14:43 vulcan systemctl[2291608]: Failed to reload pihole-ftl.service: Interactive authentication required.
Jun 02 11:14:43 vulcan systemctl[2291608]: See system logs and 'systemctl status pihole-ftl.service' for details.
Jun 02 11:14:43 vulcan systemd[1]: pihole-ftl-log-deleter.service: Main process exited, code=exited, status=1/FAILURE
Jun 02 11:14:43 vulcan systemd[1]: pihole-ftl-log-deleter.service: Failed with result 'exit-code'.
Jun 02 11:14:43 vulcan systemd[1]: Failed to start Pi-hole FTL DNS query log deleter.
```
