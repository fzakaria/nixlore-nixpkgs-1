From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotenberg fails because LibreOffice tries to write temp file to /
Date: Wed, 16 Oct 2024 20:04:45 +0000
Message-ID: <349123.c2417839147@nixpkgs.nixlore.dev>
In-Reply-To: <349123@nixpkgs.nixlore.dev>
References: <349123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349123#issuecomment-2417839147
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that `mkstemp` ist given a relative path, which creates temp file in the current working directory, which in our systemd unit is `/`:

```
# ls -l /proc/$(pidof gotenberg)/cwd
lrwxrwxrwx 1 gotenberg gotenberg 0 Oct 16 20:03 /proc/3474684/cwd -> /
```
