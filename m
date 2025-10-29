From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2024.8.5191 -> 2025.0.5296
Date: Wed, 29 Oct 2025 09:59:07 +0000
Message-ID: <411943.c3460672782@nixpkgs.nixlore.dev>
In-Reply-To: <411943@nixpkgs.nixlore.dev>
References: <411943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411943#issuecomment-3460672782
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that error and that you've got no WSP logs at all I'd search for where the libavcodec.so.61 is opened for your pid of 401996 - that's will be lines like `[pid 401996] openat(AT_FDCWD, "/lib/libavcodec.so.61.19.101", O_RDONLY) = 8` which is a successful file open or `[pid 401996] openat(AT_FDCWD, "/nix/store/zwjw9kxl3p28scw5q0wpz4rm9s69ja8k-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libavcodec.so.61", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)` which is a failure. There's likely to be several but the final one for each `pid xxx` prefix should be successful. Hopefully that will show where the files are being searched for and if found then why they're not loading. For reference, my logs show successful access to that library including reading, mmaping and finally closing it:
```
[pid 267237] openat(AT_FDCWD, "/nix/store/zwjw9kxl3p28scw5q0wpz4rm9s69ja8k-workspacesclient-2025.0.5296/lib/x86_64-linux-gnu/workspacesclient/dcv/libavcodec.so.61", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 267237] openat(AT_FDCWD, "/lib/libavcodec.so.61", O_RDONLY|O_CLOEXEC) = 3
[pid 267237] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
[pid 267237] fstat(3, {st_mode=S_IFREG|0555, st_size=18203416, ...}) = 0
[pid 267237] mmap(NULL, 21828376, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fe621235000
[pid 267237] mprotect(0x7fe6212b7000, 21274624, PROT_NONE) = 0
[pid 267237] mmap(0x7fe6212b7000, 11808768, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x82000) = 0x7fe6212b7000
[pid 267237] mmap(0x7fe621dfa000, 4358144, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xbc5000) = 0x7fe621dfa000
[pid 267237] mmap(0x7fe622222000, 479232, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xfec000) = 0x7fe622222000
[pid 267237] mmap(0x7fe622297000, 4579488, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fe622297000
[pid 267237] mmap(0x7fe6226f6000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x114c000) = 0x7fe6226f6000
[pid 267237] mmap(0x7fe6226fc000, 20480, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1152000) = 0x7fe6226fc000
[pid 267237] mmap(0x7fe622701000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1157000) = 0x7fe622701000
[pid 267237] close(3)                   = 0
```
Where calls like `read(3, ...` reference the handle ID 3 returned from the successful `openat`.

However, if that doesn't give you any clues then look for where the dcvclient is executed which will be a line like `[pid 267237] execve("/usr/lib/x86_64-linux-gnu/workspacesclient/dcv/dcvclient", ["/usr/lib/x86_64-linux-gnu/worksp"..., "info", "--disable-prompt-reconnect", "--disable-quic-probe", "--connection-block-retry-attempt"..., "30", "--standalone"], 0x561acacb90b0 /* 82 vars */ <unfinished ...>` and the `[pid xxx]` at the beginning is that of the dcvclient so you can filter down all the logs for that process.
