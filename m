From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Thu, 01 Feb 2024 01:47:40 +0000
Message-ID: <282912.c1920340611@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-1920340611
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `settings.DEBUG = true;` leads to an error in the systemd service: 

```
Jan 31 16:05:49 homeslice healthchecks-pre-start[417515]: CommandError: Compressor is disabled. Set the COMPRESS_ENABLED setting or use --force to override.
Jan 31 16:05:49 homeslice systemd[1]: healthchecks.service: Control process exited, code=exited, status=1/FAILURE
```

Adding `settings.COMPRESS_ENABLED = "True"` (or `"False"`) doesn't seem to do anything to rectify the error.

One can still run the debug server manually with: e.g. `sudo -u healthchecks healthchecks-manage runserver 0.0.0.0:8888`
