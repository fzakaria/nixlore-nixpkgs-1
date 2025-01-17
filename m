From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/public-inbox: fix test by creating Gitolite repositories
Date: Fri, 17 Jan 2025 19:49:13 +0000
Message-ID: <373522.c2599084242@nixpkgs.nixlore.dev>
In-Reply-To: <373522@nixpkgs.nixlore.dev>
References: <373522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373522#issuecomment-2599084242
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea what's up with the failure on aarch64-linux?

Looks like a race condition between the `curl` and the `public-inbox-httpd` upstream:

> nginx[1097]: 2025/01/16 19:26:04 [error] 1097#1097: *1 upstream timed out (110: Connection timed out) while reading response header from upstream, client: 2001:db8:1::1, server: machine.example.localdomain, request: "GET /inbox/ HTTP/2.0", upstream: "http://unix:/run/public-inbox-http.sock/inbox/", host: "machine.example.localdomain"

I've added a wait for the socket before the `curl` to `nginx`:
```python
machine.wait_for_unit("public-inbox-httpd.socket")
```
And removed the useless:
```python
machine.wait_for_unit("public-inbox-httpd.service")
```

@ofborg test public-inbox
