From: "LukaDeka" <LukaDeka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: seaf-server installing unstable branch fails (Unsupported upgrade)
Date: Fri, 22 Nov 2024 19:38:08 +0000
Message-ID: <352657.c2494651112@nixpkgs.nixlore.dev>
In-Reply-To: <352657@nixpkgs.nixlore.dev>
References: <352657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352657#issuecomment-2494651112
X-GitHub-Login: LukaDeka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certainly, I wasn't able to find any relevant info there, though.

```
[luka@berlin:~/nixos]$ sudo systemctl status seahub.service
● seahub.service - Seafile Server Web Frontend
     Loaded: loaded (/etc/systemd/system/seahub.service; enabled; preset: ignored)
     Active: active (running) since Fri 2024-11-22 20:12:39 CET; 24min ago
 Invocation: ed0355791a4a40cfb4ada6bcfeab63cd
    Process: 1704 ExecStartPre=/nix/store/hrcyasnd4x8rkzqyaylmq7rv1pkvdcqj-unit-script-seahub-pre-start/bin/seahub-pre-start (code=exited, status=0/SUCCESS)
   Main PID: 1724 (.gunicorn-wrapp)
         IP: 0B in, 0B out
         IO: 37.8M read, 0B written
      Tasks: 5 (limit: 9362)
     Memory: 110.8M (peak: 111.6M)
        CPU: 1.885s
     CGroup: /system.slice/seahub.service
             ├─1724 /nix/store/901c80rlps5q05bnjk1sj4zaz5k736nc-python3-3.12.7/bin/python3.12 /nix/store/082vjvvyc4srib0iq38x27yiwnl1dy0g-python3.12-gunicorn-23.0.0/bin/.gunicorn-wrapped seah>
             ├─1751 /nix/store/901c80rlps5q05bnjk1sj4zaz5k736nc-python3-3.12.7/bin/python3.12 /nix/store/082vjvvyc4srib0iq38x27yiwnl1dy0g-python3.12-gunicorn-23.0.0/bin/.gunicorn-wrapped seah>
             ├─1752 /nix/store/901c80rlps5q05bnjk1sj4zaz5k736nc-python3-3.12.7/bin/python3.12 /nix/store/082vjvvyc4srib0iq38x27yiwnl1dy0g-python3.12-gunicorn-23.0.0/bin/.gunicorn-wrapped seah>
             ├─1754 /nix/store/901c80rlps5q05bnjk1sj4zaz5k736nc-python3-3.12.7/bin/python3.12 /nix/store/082vjvvyc4srib0iq38x27yiwnl1dy0g-python3.12-gunicorn-23.0.0/bin/.gunicorn-wrapped seah>
             └─1755 /nix/store/901c80rlps5q05bnjk1sj4zaz5k736nc-python3-3.12.7/bin/python3.12 /nix/store/082vjvvyc4srib0iq38x27yiwnl1dy0g-python3.12-gunicorn-23.0.0/bin/.gunicorn-wrapped seah>

Nov 22 20:12:40 berlin gunicorn[1724]:   change_re = re.compile('(\++|\-+|\^+)')
Nov 22 20:12:41 berlin gunicorn[1724]: /nix/store/w2zi0i65bc64rh3kqnnnlglh070pnbr3-seahub-11.0.12/seahub/group/utils.py:33: SyntaxWarning: invalid escape sequence '\w'
Nov 22 20:12:41 berlin gunicorn[1724]:   return re.match('^[()（）\w\s\'\.-]+$', group_name, re.U)
Nov 22 20:12:41 berlin gunicorn[1724]: [2024-11-22 19:12:41 +0000] [1724] [INFO] Starting gunicorn 23.0.0
Nov 22 20:12:41 berlin gunicorn[1724]: [2024-11-22 19:12:41 +0000] [1724] [INFO] Listening at: unix:/run/seahub/gunicorn.sock (1724)
Nov 22 20:12:41 berlin gunicorn[1724]: [2024-11-22 19:12:41 +0000] [1724] [INFO] Using worker: sync
Nov 22 20:12:41 berlin gunicorn[1751]: [2024-11-22 19:12:41 +0000] [1751] [INFO] Booting worker with pid: 1751
Nov 22 20:12:41 berlin gunicorn[1752]: [2024-11-22 19:12:41 +0000] [1752] [INFO] Booting worker with pid: 1752
Nov 22 20:12:41 berlin gunicorn[1754]: [2024-11-22 19:12:41 +0000] [1754] [INFO] Booting worker with pid: 1754
Nov 22 20:12:41 berlin gunicorn[1755]: [2024-11-22 19:12:41 +0000] [1755] [INFO] Booting worker with pid: 1755
```

```
[luka@berlin:~/nixos]$ sudo systemctl status seaf-server.service
● seaf-server.service - Seafile server
     Loaded: loaded (/etc/systemd/system/seaf-server.service; enabled; preset: ignored)
     Active: active (running) since Fri 2024-11-22 20:12:39 CET; 24min ago
 Invocation: 4984177bd8c4417f96ec601e58d3b422
    Process: 1640 ExecStartPre=/nix/store/s7m9qmrimhawqiji2v3ng1dq80j2irsm-unit-script-seaf-server-pre-start/bin/seaf-server-pre-start (code=exited, status=0/SUCCESS)
    Process: 1657 ExecStartPost=/nix/store/xzfbyplsyhwz518h5nqsyb2c9anqhspy-unit-script-seaf-server-post-start/bin/seaf-server-post-start (code=exited, status=0/SUCCESS)
   Main PID: 1656 (seaf-server)
         IP: 0B in, 0B out
         IO: 3M read, 4K written
      Tasks: 18 (limit: 9362)
     Memory: 6M (peak: 7.6M)
        CPU: 335ms
     CGroup: /system.slice/seaf-server.service
             └─1656 /nix/store/f7w9jbm51ay4l2gyjzgdmsz9l1nf757x-seafile-server-11.0.12/bin/seaf-server --foreground -F /etc/seafile -c /var/lib/seafile/ccnet -d /var/lib/seafile/data -l /var/>

Nov 22 20:12:37 berlin systemd[1]: Starting Seafile server...
Nov 22 20:12:39 berlin systemd[1]: Started Seafile server.
```
