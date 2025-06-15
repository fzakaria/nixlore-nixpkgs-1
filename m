From: "auipga" <auipga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorcode: fails to start bundled chromadb
Date: Sun, 15 Jun 2025 13:02:03 +0000
Message-ID: <415770.c2973811114@nixpkgs.nixlore.dev>
In-Reply-To: <415770@nixpkgs.nixlore.dev>
References: <415770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415770#issuecomment-2973811114
X-GitHub-Login: auipga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An override with omitted `--log-path /var/log/chromadb/chromadb.log` works.

`sudo systemctl edit --runtime chromadb.service`

```
[Service]
ExecStart=
ExecStart=/nix/store/xxx-python3.12-chromadb-1.0.12/bin/chroma run --path /var/lib/chromadb --host 127.0.0.1 --port 8000
```
