From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2024.8.5191 -> 2025.0.5296
Date: Tue, 28 Oct 2025 10:05:18 +0000
Message-ID: <411943.c3455595456@nixpkgs.nixlore.dev>
In-Reply-To: <411943@nixpkgs.nixlore.dev>
References: <411943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411943#issuecomment-3455595456
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this worked in the past then you should have historic logs. To be clear this is`~/.local/share/Amazon Web Services/Amazon WorkSpaces/logs/WSP/`

I do not have that file or directory at all:

```
❯ ll -R  ~/.local/share/Amazon\ Web\ Services/Amazon\ WorkSpaces/
drwxr-xr-x - pol 28 oct 10:58 logs

'/home/pol/.local/share/Amazon Web Services/Amazon WorkSpaces/logs':
.rw-r--r-- 30k pol 24 oct 10:51 WorkSpacesClient_2025_10_24_09_48_25.log
.rw-r--r-- 15k pol 24 oct 11:00 WorkSpacesClient_2025_10_24_09_58_33.log
.rw-r--r-- 15k pol 24 oct 11:43 WorkSpacesClient_2025_10_24_10_42_47.log
.rw-r--r-- 32k pol 28 oct 11:01 WorkSpacesClient_2025_10_28_09_58_56.log

~ 
❯
```

> 
> Do you get anything useful from `strace -f`?

I generated a log of 50MB in a few seconds, extremely verbose, but I don't find anything relevant (never used `strace -f` before). What should I look for?

Grepping for `error`, I have found:

- `[pid 401996] writev(2, [{iov_base="/usr/lib/x86_64-linux-gnu/worksp"..., iov_len=56}, {iov_base=": ", iov_len=2}, {iov_base="error while loading shared libra"..., iov_len=36}, {iov_base=": ", iov_len=2}, {iov_base="libavcodec.so.61", iov_len=16}, {iov_base=": ", iov_len=2}, {iov_base="cannot open shared object file", iov_len=30}, {iov_base=": ", iov_len=2}, {iov_base="No such file or directory", iov_len=25}, {iov_base="\n", iov_len=1}], 10) = 172`
