From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.influxdb2
Date: Tue, 24 Sep 2024 15:06:45 +0000
Message-ID: <344229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344229
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build -A nixosTests.influxdb2`

[Hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.influxdb2.x86_64-linux/all) shows that the job has been broken for a while (about 2 months), and possibly also a bit flaky.

### Build logs

I'm not sure if this is enough context -- but here's a part of the log:
```
machine # [   13.449575] systemd[1]: influxdb2.service: Control process exited, code=killed, status=15/TERM                                                                                                             
machine # [   13.452084] systemd[1]: influxdb2.service: Failed with result 'signal'.                                                                                                                                    
machine # [   13.454494] systemd[1]: Stopped InfluxDB is an open-source, distributed, time series database.                                                                                                             
machine # [   13.454993] systemd[1]: influxdb2.service: Consumed 527ms CPU time, 64.6M memory peak, 34.5K incoming IP traffic, 34.5K outgoing IP traffic.                                                               
machine # [   13.456841] systemd[1]: Starting InfluxDB is an open-source, distributed, time series database...                                                                                                          
machine # [   13.467862] systemd[1]: run-credentials-influxdb2.service.mount: Deactivated successfully.                                                                                                                 
machine # [   13.488269] influxdb2-pre-start[1218]: Updated token: 'mytoken - operator token - 564627179c9721311469c32918484a63'                                                                                        
machine # [   13.507480] systemd[1]: run-credentials-influxdb2.service.mount: Deactivated successfully.                                                                                                                 
machine # [   13.511140] (influxd)[1222]: influxdb2.service: Failed to set up credentials: Protocol error                                                                                                               
machine # [   13.511762] (influxd)[1222]: influxdb2.service: Failed at step CREDENTIALS spawning /nix/store/rgakzi7i4impvx2xdj7ks0hiajn2ppsr-influxdb2/bin/influxd: Protocol error                                      
machine # [   13.514283] systemd[1]: influxdb2.service: Main process exited, code=exited, status=243/CREDENTIALS                                                                                                        
machine # [   13.535419] fjw7jdz77clsk338q6gfimyag8yf4lc5-post-start-provision[1223]: /nix/store/fjw7jdz77clsk338q6gfimyag8yf4lc5-post-start-provision: line 13: kill: (1222) - No such process                         
machine # [   13.536557] fjw7jdz77clsk338q6gfimyag8yf4lc5-post-start-provision[1223]: Main server died, giving up...                                                                                                    
machine # [   13.537669] systemd[1]: influxdb2.service: Control process exited, code=exited, status=1/FAILURE
machine # [   13.538347] systemd[1]: influxdb2.service: Failed with result 'exit-code'.
machine # [   13.541869] systemd[1]: Failed to start InfluxDB is an open-source, distributed, time series database.
machine # [   13.542580] systemd[1]: influxdb2.service: Consumed 42ms CPU time, 3.2M memory peak, 100B incoming IP traffic, 140B outgoing IP traffic.
```
### Additional context

I wanted to fix https://github.com/NixOS/nixpkgs/issues/317017 but now getting somewhat blocked because the tests don't work.

### Notify maintainers

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344229
