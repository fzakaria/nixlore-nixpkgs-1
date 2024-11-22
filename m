From: "LukaDeka" <LukaDeka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: seaf-server installing unstable branch fails (Unsupported upgrade)
Date: Fri, 22 Nov 2024 19:53:32 +0000
Message-ID: <352657.c2494688297@nixpkgs.nixlore.dev>
In-Reply-To: <352657@nixpkgs.nixlore.dev>
References: <352657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352657#issuecomment-2494688297
X-GitHub-Login: LukaDeka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the response, I have a few months of logs there. I changed the password and rebuilt it, these are the new logs:
```
Nov 22 20:50:36 berlin systemd[1]: Stopping Seafile Server Web Frontend...
Nov 22 20:50:36 berlin gunicorn[1751]: [2024-11-22 19:50:36 +0000] [1751] [INFO] Worker exiting (pid: 1751)
Nov 22 20:50:36 berlin gunicorn[1752]: [2024-11-22 19:50:36 +0000] [1752] [INFO] Worker exiting (pid: 1752)
Nov 22 20:50:36 berlin gunicorn[1755]: [2024-11-22 19:50:36 +0000] [1755] [INFO] Worker exiting (pid: 1755)
Nov 22 20:50:36 berlin gunicorn[1724]: [2024-11-22 19:50:36 +0000] [1724] [INFO] Shutting down: Master
Nov 22 20:50:37 berlin systemd[1]: seahub.service: Deactivated successfully.
Nov 22 20:50:37 berlin systemd[1]: Stopped Seafile Server Web Frontend.
Nov 22 20:50:37 berlin systemd[1]: seahub.service: Consumed 3.496s CPU time, 298.5M memory peak, 38.1M read from disk.
Nov 22 20:50:38 berlin systemd[1]: Starting Seafile Server Web Frontend...
Nov 22 20:50:38 berlin systemd[1]: Started Seafile Server Web Frontend.
Nov 22 20:50:39 berlin gunicorn[5117]: /nix/store/w2zi0i65bc64rh3kqnnnlglh070pnbr3-seahub-11.0.12/seahub/settings.py:915: SyntaxWarning: invalid escape sequence '\w'
Nov 22 20:50:39 berlin gunicorn[5117]:   match = re.search('^EXTRA_(\w+)', attr)
Nov 22 20:50:39 berlin gunicorn[5117]: /nix/store/w2zi0i65bc64rh3kqnnnlglh070pnbr3-seahub-11.0.12/seahub/utils/htmldiff.py:1383: SyntaxWarning: invalid escape sequence '\+'
Nov 22 20:50:39 berlin gunicorn[5117]:   change_re = re.compile('(\++|\-+|\^+)')
Nov 22 20:50:40 berlin gunicorn[5117]: /nix/store/w2zi0i65bc64rh3kqnnnlglh070pnbr3-seahub-11.0.12/seahub/group/utils.py:33: SyntaxWarning: invalid escape sequence '\w'
Nov 22 20:50:40 berlin gunicorn[5117]:   return re.match('^[()（）\w\s\'\.-]+$', group_name, re.U)
Nov 22 20:50:40 berlin gunicorn[5117]: [2024-11-22 19:50:40 +0000] [5117] [INFO] Starting gunicorn 23.0.0
Nov 22 20:50:40 berlin gunicorn[5117]: [2024-11-22 19:50:40 +0000] [5117] [INFO] Listening at: unix:/run/seahub/gunicorn.sock (5117)
Nov 22 20:50:40 berlin gunicorn[5117]: [2024-11-22 19:50:40 +0000] [5117] [INFO] Using worker: sync
Nov 22 20:50:40 berlin gunicorn[5227]: [2024-11-22 19:50:40 +0000] [5227] [INFO] Booting worker with pid: 5227
Nov 22 20:50:40 berlin gunicorn[5228]: [2024-11-22 19:50:40 +0000] [5228] [INFO] Booting worker with pid: 5228
Nov 22 20:50:40 berlin gunicorn[5235]: [2024-11-22 19:50:40 +0000] [5235] [INFO] Booting worker with pid: 5235
Nov 22 20:50:40 berlin gunicorn[5237]: [2024-11-22 19:50:40 +0000] [5237] [INFO] Booting worker with pid: 5237
```
```
Okt 17 08:22:54 berlin seahub-pre-start[3548]: Apply all migrations: abuse_reports, admin_log, api2, auth, avatar, base, captcha, contacts, contenttypes, database, django_cas_ng, drafts...
```
I couldn't find `password` here though...
