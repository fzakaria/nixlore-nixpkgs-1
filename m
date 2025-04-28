From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Mon, 28 Apr 2025 12:47:29 +0000
Message-ID: <402086.c2835132265@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2835132265
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be `JAVA_TOOL_OPTIONS = "-Dfile.encoding=utf-8";`?

That is a safe option to set and not related. I tried the below and it fixed this issue, but another test started failing.

```nix
  preCheck = ''
    export LANG=C.UTF-8
    export LC_ALL=C.UTF-8
  '';
```
