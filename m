From: "RealTirex" <RealTirex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: wait until service is ready
Date: Thu, 19 Dec 2024 23:03:01 +0000
Message-ID: <344246.c2555923309@nixpkgs.nixlore.dev>
In-Reply-To: <344246@nixpkgs.nixlore.dev>
References: <344246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344246#issuecomment-2555923309
X-GitHub-Login: RealTirex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I think your fix messed up running influxdb2 for an instance with custom TLS certificate:
```
Dec 19 18:19:25 influx1 influxd[12480]: ts=2024-12-19T17:19:25.277535Z lvl=info msg="http: TLS handshake error from [::1]:47806: client sent an HTTP request to an HTTPS server" log_id=0tZzepZW000 service=http
Dec 19 18:19:25 influx1 systemd[1]: influxdb2.service: start-post operation timed out. Terminating.
Dec 19 18:19:25 influx1 systemd[1]: influxdb2.service: Control process exited, code=killed, status=15/TERM
Dec 19 18:19:27 influx1 systemd[1]: influxdb2.service: Failed with result 'timeout'
```
In past, influxdb2 was working properly.

I think workaround for this problem might be to execute the `influx ping --skip-verify` command, but I don't think this is a clean solution.
