From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wpa_supplicant: finetune service dependencies
Date: Sun, 05 Jan 2025 13:02:11 +0000
Message-ID: <366953.c2571619349@nixpkgs.nixlore.dev>
In-Reply-To: <366953@nixpkgs.nixlore.dev>
References: <366953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366953#issuecomment-2571619349
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't nixos-rebuild leave service restarts up to systemd itself by reloading PID1? I believe such reload queues up jobs and upholds/upheldBy steps away if there are pending jobs on the service.

I'm not sure what happens now that nixos-rebuild has been rewritten, but the script used to do
```perl
if (scalar(keys(%units_to_stop)) > 0) {
   if (scalar(@units_to_stop_filtered)) {
       print STDERR "stopping the following units: ", join(", ", @units_to_stop_filtered), "\n";
   }
   system("$cur_systemd/systemctl", "stop", "--", sort(keys(%units_to_stop)));
}
```
So what probably happens is the unit is stopped, then restarted immediately, the new system is activated and the old unit remains as a zombie.
