From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Thu, 18 Jul 2024 19:10:43 +0000
Message-ID: <314998.c2237347334@nixpkgs.nixlore.dev>
In-Reply-To: <314998@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#issuecomment-2237347334
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a blocker to this PR at all since it concerns only the example in the top post but

```
            openBinary = true;
            matchCredentials = true;
```

These two break coreutils `make check` which depends on being able to close stdin / fd 0. Removing these two options seem to be all that's needed to fix the problem

(It's `openBinary` that causes the problem but `matchCredentials` requires that.)

Posting this so that people having this problem can search "coreutils" on this page and find this post.
