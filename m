From: "tarneaux" <tarneaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-abbr: >=v6.2.0 hangs on `_abbr_init:dependencies`
Date: Sun, 15 Jun 2025 16:23:31 +0000
Message-ID: <417007.c2974190875@nixpkgs.nixlore.dev>
In-Reply-To: <417007@nixpkgs.nixlore.dev>
References: <417007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417007#issuecomment-2974190875
X-GitHub-Login: tarneaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So apparently the only change between v6.1.0 and v6.2.0 in the offending function is this added line:
```sh
source ${ABBR_SOURCE_PATH}/zsh-job-queue/zsh-job-queue.zsh __zsh-abbr
```

... So the issue is with zsh-job-queue's initialization.
