From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomanagedocker: init at 1.4
Date: Tue, 08 Oct 2024 17:26:35 +0000
Message-ID: <347300.r2355113649@nixpkgs.nixlore.dev>
In-Reply-To: <347300@nixpkgs.nixlore.dev>
References: <347300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347300#pullrequestreview-2355113649
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 347300` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gomanagedocker
```console
error: builder for '/nix/store/h0jvqcz4dchimaalspjyp16kickl8b0b-source.drv' failed with exit code 1;
       last 12 log lines:
       >
       > trying https://github.com/ajayd-san/gomanagedocker/archive/v1.4.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100   105  100   105    0     0     88      0  0:00:01  0:00:01 --:--:--    88
       > unpacking source archive /tmp/nix-build-source.drv-0/v1.4.tar.gz
       > tar: This does not look like a tar archive
       >
       > gzip: stdin: not in gzip format
       > tar: Child returned status 1
       > tar: Error is not recoverable: exiting now
       > do not know how to unpack source archive /tmp/nix-build-source.drv-0/v1.4.tar.gz
```
---

This is most likely because of the following error:
> the given path has multiple possibilities: #<Git::Ref:0x00007f6aab6371e0>, #<Git::Ref:0x00007f6aab636a60>
