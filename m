From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.3.16 -> 0.3.18
Date: Wed, 04 Sep 2024 17:18:59 +0000
Message-ID: <339588.c2329601520@nixpkgs.nixlore.dev>
In-Reply-To: <339588@nixpkgs.nixlore.dev>
References: <339588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339588#issuecomment-2329601520
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a huge stacktrace in the tests:

```
vm-test-run-open-webui> machine # [   14.784135] open-webui[810]: │ ❱  240 │   │   raise SameFileError("{!r} and {!r} are the same file".format( │
vm-test-run-open-webui> machine # [   14.784910] open-webui[810]: │    241 │                                                                     │
vm-test-run-open-webui> machine # [   14.785681] open-webui[810]: │    242 │   file_size = 0                                                     │
vm-test-run-open-webui> machine # [   14.786454] open-webui[810]: │    243 │   for i, fn in enumerate([src, dst]):                               │
vm-test-run-open-webui> machine # [   14.787251] open-webui[810]: │                                                                              │
vm-test-run-open-webui> machine # [   14.787970] open-webui[810]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
vm-test-run-open-webui> machine # [   14.789460] open-webui[810]: │ │             dst = PosixPath('/var/lib/private/open-webui/.webui_secret_… │ │
vm-test-run-open-webui> machine # [   14.790259] open-webui[810]: │ │ follow_symlinks = True                                                   │ │
vm-test-run-open-webui> machine # [   14.791046] open-webui[810]: │ │             src = PosixPath('/var/lib/private/open-webui/.webui_secret_… │ │
vm-test-run-open-webui> machine # [   14.791801] open-webui[810]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
vm-test-run-open-webui> machine # [   14.793354] open-webui[810]: ╰──────────────────────────────────────────────────────────────────────────────╯
vm-test-run-open-webui> machine # [   14.794934] open-webui[810]: SameFileError: PosixPath('/var/lib/private/open-webui/.webui_secret_key') and
vm-test-run-open-webui> machine # [   14.795667] open-webui[810]: PosixPath('/var/lib/private/open-webui/.webui_secret_key') are the same file
```

#investigationOngoing
