From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_gcalcli:_Runtime_error_=E2=80=9CNo_module_named_'google.api?= =?utf-8?q?=5Fcore'=E2=80=9D?=
Date: Sat, 24 Aug 2024 00:19:13 +0000
Message-ID: <326353.c2307949845@nixpkgs.nixlore.dev>
In-Reply-To: <326353@nixpkgs.nixlore.dev>
References: <326353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326353#issuecomment-2307949845
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To confirm, this is the correct behavior as well?
```nix
installCheckPhase = ''
  $out/bin/gcalcli --help > /dev/null
'';
```
```
Running phase: installCheckPhase
Traceback (most recent call last):
  File "/nix/store/4y61mj1rj4cznwh0z7g4gyy3gnbarlfv-gcalcli-4.3.0/bin/.gcalcli-wrapped", line 6, in <module>
    from gcalcli.cli import main
  File "/nix/store/4y61mj1rj4cznwh0z7g4gyy3gnbarlfv-gcalcli-4.3.0/lib/python3.12/site-packages/gcalcli/cli.py", line 30, in <mo>
    from gcalcli.gcal import GoogleCalendarInterface
  File "/nix/store/4y61mj1rj4cznwh0z7g4gyy3gnbarlfv-gcalcli-4.3.0/lib/python3.12/site-packages/gcalcli/gcal.py", line 31, in <m>
    from apiclient.discovery import build
  File "/nix/store/91nxk20nnl21s3micpsypv0pfb9gzrqf-python3.12-google-api-python-client-2.135.0/lib/python3.12/site-packages/ap>
    from googleapiclient import channel, discovery, errors, http, mimeparse, model
  File "/nix/store/91nxk20nnl21s3micpsypv0pfb9gzrqf-python3.12-google-api-python-client-2.135.0/lib/python3.12/site-packages/go>
    import google.api_core.client_options
ModuleNotFoundError: No module named 'google.api_core'
```
