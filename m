From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Tue, 20 May 2025 06:56:49 +0000
Message-ID: <357830.c2893182365@nixpkgs.nixlore.dev>
In-Reply-To: <357830@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#issuecomment-2893182365
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service doesn't seem to work:
```
May 20 09:53:53 localhost systemd[1]: Started omnom.service.
May 20 09:53:53 localhost omnom-start[128583]: panic: mkdir /data: permission denied
May 20 09:53:53 localhost omnom-start[128583]: goroutine 1 [running]:
May 20 09:53:53 localhost omnom-start[128583]: github.com/asciimoo/omnom/cmd.initStorage()
May 20 09:53:53 localhost omnom-start[128583]:         github.com/asciimoo/omnom/cmd/cmd.go:44 +0xb4
May 20 09:53:53 localhost omnom-start[128583]: github.com/asciimoo/omnom/cmd.initDB(0xc0000b4b00?, {0xd6e83a?, 0x4?, 0xd6e762?})
May 20 09:53:53 localhost omnom-start[128583]:         github.com/asciimoo/omnom/cmd/cmd.go:31 +0x13
May 20 09:53:53 localhost omnom-start[128583]: github.com/spf13/cobra.(*Command).execute(0x137a460, {0xc000199b80, 0x2, 0x2})
May 20 09:53:53 localhost omnom-start[128583]:         github.com/spf13/cobra@v1.8.1/command.go:974 +0xa2e
May 20 09:53:53 localhost omnom-start[128583]: github.com/spf13/cobra.(*Command).ExecuteC(0x137a180)
May 20 09:53:53 localhost omnom-start[128583]:         github.com/spf13/cobra@v1.8.1/command.go:1117 +0x44f
May 20 09:53:53 localhost omnom-start[128583]: github.com/spf13/cobra.(*Command).Execute(...)
May 20 09:53:53 localhost omnom-start[128583]:         github.com/spf13/cobra@v1.8.1/command.go:1041
May 20 09:53:53 localhost omnom-start[128583]: github.com/asciimoo/omnom/cmd.Execute()
May 20 09:53:53 localhost omnom-start[128583]:         github.com/asciimoo/omnom/cmd/cmd.go:223 +0x1a
May 20 09:53:53 localhost omnom-start[128583]: main.main()
May 20 09:53:53 localhost omnom-start[128583]:         github.com/asciimoo/omnom/omnom.go:8 +0xf
May 20 09:53:53 localhost systemd[1]: omnom.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
May 20 09:53:53 localhost systemd[1]: omnom.service: Failed with result 'exit-code'.
```
```
% cat /nix/store/a7zp0gs1w79vsr1ymnxgkc8kik3afgl8-unit-script-omnom-start/bin/omnom-start
#!/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash
set -e

install -m 600 /nix/store/giksd3gvpl2af2jxyvb0s3vi3sh1grq7-omnom-config.yml $STATE_DIRECTORY/config.yml



/nix/store/2jwn2p7dm88ig4sbdhw31ajr3lmcmsx5-omnom-0.3.0/bin/omnom listen --config "$STATE_DIRECTORY/config.yml"


% cat /nix/store/giksd3gvpl2af2jxyvb0s3vi3sh1grq7-omnom-config.yml
app:
  debug: false
  disable_signup: false
  results_per_page: 20
db:
  connection: /var/lib/omnom/db.sqlite3
  type: sqlite
server:
  address: 127.0.0.1:7331
  secure_cookie: true
smtp:
  connection_timeout: 5
  host: ''
  port: 25
  send_timeout: 10
  sender: Omnom <omnom@127.0.0.1>
  tls: false
  tls_allow_insecure: false
storage:
  root: /var/lib/omnom/static/data
  type: fs
```
The config is just `services.omnom.enable = true;`.
