From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: use nixosTests.k3s as source reference for tests + minimal refactor
Date: Fri, 12 Jul 2024 20:53:11 +0000
Message-ID: <326575.c2226338731@nixpkgs.nixlore.dev>
In-Reply-To: <326575@nixpkgs.nixlore.dev>
References: <326575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326575#issuecomment-2226338731
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try tweaking it?

Yes, though I think the escape warnings were just a red-herring. It is actually looking like a race condition on the success checks, seems to work fine locally if I change it to `machine.wait_until_succeeds`. The first `crictl` check seems to take an extra 3 seconds to succeed. The following works locally: 

```
# check if container images got imported
machine.wait_until_succeeds("crictl img | grep 'test\.local/pause'", 30)
machine.wait_until_succeeds("crictl img | grep 'test\.local/hello'", 30)
```

I just did 30 seconds so that I was not waiting the default 900 for a failure if it didn't work, but logs show it as about a 3 second delay on my machine before the first check succeeds. That said, sometimes it just worked without the wait added, but it was highly inconsistent. Adding just the wait I have not had it fail so far.
