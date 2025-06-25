From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix a 17 year old bug by using --with-mantype=doc
Date: Wed, 25 Jun 2025 10:38:36 +0000
Message-ID: <419785.c3004293746@nixpkgs.nixlore.dev>
In-Reply-To: <419785@nixpkgs.nixlore.dev>
References: <419785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419785#issuecomment-3004293746
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another head-scratcher in the diff: author tags appear to be reordered backwards in order of reference, causing weirdness like this:

```diff
-       S. Lehtinen and T. Ylonen, [4mSSH[24m [4mFile[24m [4mTransfer[24m [4mProtocol[24m, draft-ietf-secsh-filexfer-00.txt, January 2001, work in progress material.
+       T. Ylonen and S. Lehtinen, [4mSSH[24m [4mFile[24m [4mTransfer[24m [4mProtocol[24m, draft-ietf-secsh-filexfer-00.txt, January 2001, work in progress material.
```

The actual ordering in the RFC is Ylonen first.
