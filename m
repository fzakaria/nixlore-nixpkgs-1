From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oink: restart oink.service on failure
Date: Thu, 16 Oct 2025 08:14:34 +0000
Message-ID: <408622.c3409726719@nixpkgs.nixlore.dev>
In-Reply-To: <408622@nixpkgs.nixlore.dev>
References: <408622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408622#issuecomment-3409726719
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran my server on this branch for months and it seems to do the trick. Every once it a bit, (it varies) the porkbun API returns 503 with some html which crashes oink but after a 10 second restart delay the daemon is up and running again.

oink journal
<pre>
Oct 11 21:24:59 systemd[1]: Started Dynamic DNS client for Porkbun.
Oct 12 03:56:54 oink-start[347408]: 2025/10/12 03:56:54 error decoding API response: invalid character '<' looking for beginning of value (status: 503)
Oct 12 03:56:54 systemd[1]: oink.service: Main process exited, code=exited, status=1/FAILURE
Oct 12 03:56:54 systemd[1]: oink.service: Failed with result 'exit-code'.
Oct 12 03:56:54 systemd[1]: oink.service: Consumed 814ms CPU time, 8.1M memory peak, 12K read from disk, 221.9K incoming IP traffic, 83.7K outgoing IP traffic.
Oct 12 03:57:04 systemd[1]: oink.service: Scheduled restart job, restart counter is at 454.
Oct 12 03:57:04 systemd[1]: Started Dynamic DNS client for Porkbun.
Oct 12 06:42:42 oink-start[357701]: 2025/10/12 06:42:42 error decoding API response: invalid character '<' looking for beginning of value (status: 503)
Oct 12 06:42:42 systemd[1]: oink.service: Main process exited, code=exited, status=1/FAILURE
Oct 12 06:42:42 systemd[1]: oink.service: Failed with result 'exit-code'.
Oct 12 06:42:42 systemd[1]: oink.service: Consumed 418ms CPU time, 8.3M memory peak, 98.3K incoming IP traffic, 36.9K outgoing IP traffic.
Oct 12 06:42:52 systemd[1]: oink.service: Scheduled restart job, restart counter is at 455.
Oct 12 06:42:52 systemd[1]: Started Dynamic DNS client for Porkbun.
Oct 12 18:16:46 oink-start[359731]: 2025/10/12 18:16:46 error decoding API response: invalid character '<' looking for beginning of value (status: 503)
Oct 12 18:16:46 systemd[1]: oink.service: Main process exited, code=exited, status=1/FAILURE
Oct 12 18:16:46 systemd[1]: oink.service: Failed with result 'exit-code'.
Oct 12 18:16:46 systemd[1]: oink.service: Consumed 1.423s CPU time, 8.1M memory peak, 394.1K incoming IP traffic, 152.3K outgoing IP traffic.
Oct 12 18:16:56 systemd[1]: oink.service: Scheduled restart job, restart counter is at 456.
Oct 12 18:16:56 systemd[1]: Started Dynamic DNS client for Porkbun.
</pre>
