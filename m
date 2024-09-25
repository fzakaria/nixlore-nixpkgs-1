From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.influxdb2
Date: Wed, 25 Sep 2024 06:22:23 +0000
Message-ID: <344229.c2373131986@nixpkgs.nixlore.dev>
In-Reply-To: <344229@nixpkgs.nixlore.dev>
References: <344229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344229#issuecomment-2373131986
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried removing the `if ! kill -0 ...` block from influxdb2.nix, but the result is the same (failure):

```
machine # [   11.211812] (influxd)[1114]: influxdb2.service: Failed to set up credentials: Protocol error                                                                                                               
machine # [   11.212970] (influxd)[1114]: influxdb2.service: Failed at step CREDENTIALS spawning /nix/store/rgakzi7i4impvx2xdj7ks0hiajn2ppsr-influxdb2/bin/influxd: Protocol error                                      
machine # [   11.217320] systemd[1]: influxdb2.service: Main process exited, code=exited, status=243/CREDENTIALS                                                                                                        
```
