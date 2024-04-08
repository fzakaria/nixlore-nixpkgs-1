From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srs: init at 5.0-r2
Date: Mon, 08 Apr 2024 17:39:47 +0000
Message-ID: <302611.c2043310811@nixpkgs.nixlore.dev>
In-Reply-To: <302611@nixpkgs.nixlore.dev>
References: <302611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302611#issuecomment-2043310811
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you create in a writeable directory a folder "objs", and call the program from there, it seems to do something:
```

 cat objs/srs.log 
[2024-04-08 19:38:24.211][INFO][3196216][0439bg32] SRS/5.0.210(Bee), MIT
[2024-04-08 19:38:24.211][INFO][3196216][0439bg32] authors: Winlin<winlin@vip.126.com> ZhaoWenjie<zhaowenjie@tal.com> ShiWei<shiwei05@kuaishou.com> XiaoZhihong<hondaxiao@tencent.com> WuPengqiang<pengqiang.wpq@alibaba-inc.com> XiaLixin<xialixin@kanzhun.com> LiPeng<mozhan.lp@alibaba-inc.com> ChenGuanghua<jinxue.cgh@alibaba-inc.com> ChenHaibo<nmgchenhaibo@foxmail.com> and https://github.com/ossrs/srs/blob/develop/trunk/AUTHORS.md#contributors
[2024-04-08 19:38:24.211][INFO][3196216][0439bg32] cwd=/home/rucadi/FULLRUCADINIXPKGS, work_dir=./, build: 2024-04-08 16:16:43, configure: --prefix=/nix/store/n9b0zmfjrpavhldcw6pwmhzf7lc3xyii-srs-5.0-r2 --generic-linux=on, uname: Linux localhost 5.15.146.1-microsoft-standard-WSL2 #1 SMP Thu Jan 11 04:09:03 UTC 2024 x86_64 GNU/Linux, osx: 0, env: 0, pkg: 
[2024-04-08 19:38:24.211][INFO][3196216][0439bg32] configure detail: --prefix=/nix/store/n9b0zmfjrpavhldcw6pwmhzf7lc3xyii-srs-5.0-r2 --config=conf/srs.conf --osx=off --hls=on --hds=off --dvr=on --ssl=on --https=on --ssl-1-0=off --ssl-local=off --sys-ssl=off --transcode=on --ingest=on --stat=on --http-callback=on --http-server=on --stream-converter=on --http-api=on --utest=off --srt=on --sys-srt=off --rtc=on --gb28181=off --simulator=off --cxx11=on --cxx14=off --backtrace=on --ffmpeg-fit=on --sys-ffmpeg=off --ffmpeg-opus=off --nasm=on --srtp-nasm=on --sys-srtp=off --clean=on --gperf=off --gmc=off --gmd=off --gmp=off --gcp=off --gprof=off --static=off --shared-st=off --shared-srt=reserved --shared-ffmpeg=reserved --shared-srtp=reserved --log-verbose=off --log-info=off --log-trace=on --log-level_v2=on --gcov=off --apm=off --debug=off --debug-stats=off --cross-build=off --sanitizer=on --sanitizer-static=off --sanitizer-log=off --cygwin64=off --single-thread=off --generic-linux=on --build-cache=on --cc=gcc --cxx=g++ --ar=ar --ld=ld --randlib=randlib
[2024-04-08 19:38:24.211][INFO][3196216][0439bg32] srs checking config...
[2024-04-08 19:38:24.212][INFO][3196216][0439bg32] ips, iface[0] eth0 ipv4 0x11043 172.25.151.238, iface[1] eth0 ipv6 0x11043 fe80::215:5dff:fe83:16c5%eth0
[2024-04-08 19:38:24.212][INFO][3196216][0439bg32] devices, intranet eth0 172.25.151.238, intranet eth0 fe80::215:5dff:fe83:16c5%eth0
[2024-04-08 19:38:24.212][WARN][3196216][0439bg32][22] stats network use index=0, ip=172.25.151.238, ifname=eth0
[2024-04-08 19:38:24.212][WARN][3196216][0439bg32][22] stats disk not configed, disk iops disabled.
[2024-04-08 19:38:24.212][INFO][3196216][0439bg32] you can check log by: tail -n 30 -f ./objs/srs.log
[2024-04-08 19:38:24.212][INFO][3196216][0439bg32] please check SRS by: ./etc/init.d/srs status
[2024-04-08 19:38:24.212][INFO][3196216][0439bg32] features, rch:on, dash:on, hls:on, hds:off, srt:on, hc:on, ha:on, hs:on, hp:on, dvr:on, trans:on, inge:on, stat:on, sc:on
[2024-04-08 19:38:24.212][INFO][3196216][0439bg32] SRS on amd64 x86_64, conf:result/conf/srs.conf, limit:1000, writev:1024, encoding:little-endian, HZ:100
[2024-04-08 19:38:24.212][INFO][3196216][0439bg32] mw sleep:350ms. mr enabled:on, default:0, sleep:350ms
[2024-04-08 19:38:24.212][INFO][3196216][0439bg32] gc:on, pq:30000ms, cscc:[0,16), csa:on, tn:on(may hurts performance), ss:auto(guess by merged write)
[2024-04-08 19:38:24.212][INFO][3196216][0439bg32] system default latency(ms): mw(0-350) + mr(0-350) + play-queue(0-30000)
[2024-04-08 19:38:24.212][INFO][3196216][0439bg32] start daemon mode...
[2024-04-08 19:38:24.213][INFO][3196217][0439bg32] father process exit
[2024-04-08 19:38:24.213][INFO][3196218][0439bg32] son(daemon) process running.
[2024-04-08 19:38:24.213][INFO][3196218][0439bg32] write pid=3196218 to ./objs/srs.pid success!
[2024-04-08 19:38:24.213][INFO][3196218][0439bg32] Thread #1(primordial): init name=srs-master-1, interval=5000ms
[2024-04-08 19:38:24.214][INFO][3196218][0439bg32] Pool: Start threads primordial=1, hybrids=1 ok
[2024-04-08 19:38:24.214][INFO][3196218][37bb5877] Thread #2: run with tid=3196219, entry=0x60c000000400, label=hybrid, name=srs-hybrid-2
[2024-04-08 19:38:24.219][INFO][3196216][0439bg32] grandpa process exit.
[2024-04-08 19:38:24.224][INFO][3196218][37bb5877] fingerprint=86:B6:35:B1:67:7D:73:8A:98:E9:1F:D6:F8:95:FD:6D:55:0B:21:AD:07:28:93:B5:D6:9F:AB:33:79:E2:55:8D
[2024-04-08 19:38:24.224][INFO][3196218][37bb5877] CircuitBreaker: enabled=1, high=2x90, critical=1x95, dying=5x99
[2024-04-08 19:38:24.224][INFO][3196218][37bb5877] http flv live stream, vhost=__defaultVhost__, mount=[vhost]/[app]/[stream].flv
[2024-04-08 19:38:24.225][INFO][3196218][37bb5877] http: root mount to ./objs/nginx/html
[2024-04-08 19:38:24.225][INFO][3196218][37bb5877] server main cid=37bb5877, pid=3196218, ppid=3196217, asprocess=0
[2024-04-08 19:38:24.225][INFO][3196218][37bb5877] RTMP listen at tcp://0.0.0.0:1935, fd=10
[2024-04-08 19:38:24.225][INFO][3196218][37bb5877] HTTP-API listen at tcp://0.0.0.0:1985, fd=11
[2024-04-08 19:38:24.225][INFO][3196218][37bb5877] HTTP-Server listen at tcp://0.0.0.0:8080, fd=12
[2024-04-08 19:38:24.225][INFO][3196218][37bb5877] signal installed, reload=1, reopen=10, fast_quit=15, grace_quit=3
[2024-04-08 19:38:24.226][INFO][3196218][37bb5877] http: api mount /console to ./objs/nginx/html/console
[2024-04-08 19:38:24.226][INFO][3196218][37bb5877] rtc listen at udp://0.0.0.0:8000, fd=13
[2024-04-08 19:38:24.227][INFO][3196218][5t67znz4] Hybrid cpu=0.00%,43MB
[2024-04-08 19:38:24.227][INFO][3196218][03df89r5] TCP: connection manager run, conns=0
[2024-04-08 19:38:24.227][INFO][3196218][6403sqn7] SRT: connection manager run, conns=0
[2024-04-08 19:38:24.227][INFO][3196218][h5534t06] UDP #13 LISTEN at 0.0.0.0:8000, SO_SNDBUF(default=212992, expect=10485760, actual=425984, r0=0), SO_RCVBUF(default=212992, expect=10485760, actual=425984, r0=0)
[2024-04-08 19:38:24.227][INFO][3196218][3fttw512] RTC: connection manager run, conns=0
[2024-04-08 19:38:29.215][INFO][3196218][5t67znz4] Hybrid cpu=0.00%,43MB
[2024-04-08 19:38:29.219][INFO][3196218][0439bg32] Process: cpu=0.00%,43MB, threads=2
[2024-04-08 19:38:34.216][INFO][3196218][5t67znz4] Hybrid cpu=1.00%,43MB
[2024-04-08 19:38:34.224][INFO][3196218][0439bg32] Process: cpu=0.00%,43MB, threads=2
[2024-04-08 19:38:39.216][INFO][3196218][5t67znz4] Hybrid cpu=1.00%,43MB, cid=1,1, timer=62,0,0, clock=1,48,1,0,0,0,0,0,0
[2024-04-08 19:38:39.229][INFO][3196218][0439bg32] Process: cpu=0.00%,43MB, threads=2
[2024-04-08 19:38:44.216][INFO][3196218][5t67znz4] Hybrid cpu=0.00%,44MB, cid=1,1, timer=62,0,0, clock=1,48,1,0,0,0,0,0,0
[2024-04-08 19:38:44.235][INFO][3196218][0439bg32] Process: cpu=1.00%,44MB, threads=2
[2024-04-08 19:38:49.217][INFO][3196218][5t67znz4] Hybrid cpu=1.00%,44MB, cid=1,1, timer=62,0,0, clock=1,48,1,0,0,0,0,0,0
[2024-04-08 19:38:49.240][INFO][3196218][0439bg32] Process: cpu=0.00%,44MB, threads=2
[2024-04-08 19:38:54.217][INFO][3196218][5t67znz4] Hybrid cpu=0.00%,44MB, cid=1,0, timer=61,0,0, clock=0,46,1,0,0,0,0,0,0
[2024-04-08 19:38:54.245][INFO][3196218][0439bg32] Process: cpu=1.00%,44MB, threads=2
[2024-04-08 19:38:59.217][INFO][3196218][5t67znz4] Hybrid cpu=0.00%,44MB, cid=1,0, timer=61,0,0, clock=0,46,1,0,0,0,0,0,0
[2024-04-08 19:38:59.251][INFO][3196218][0439bg32] Process: cpu=0.00%,44MB, threads=2
```
