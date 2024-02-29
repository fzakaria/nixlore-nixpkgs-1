From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lan-mouse: init at 0.6.0
Date: Thu, 29 Feb 2024 13:50:37 +0000
Message-ID: <292333.r1908899995@nixpkgs.nixlore.dev>
In-Reply-To: <292333@nixpkgs.nixlore.dev>
References: <292333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292333#pullrequestreview-1908899995
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some feedback below.

Also, the program fails to start on my end. `strace` indicates that it can't find the applicable socket:

```
socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC, 0) = 10
connect(10, {sa_family=AF_UNIX, sun_path="/run/user/1000/lan-mouse-socket.sock"}, 39) = -1 ENOENT (No such file or directory)
close(10)
```
