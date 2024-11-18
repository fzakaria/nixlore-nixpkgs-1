From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: disable some tests on FreeBSD
Date: Mon, 18 Nov 2024 00:28:00 +0000
Message-ID: <356761.c2481704663@nixpkgs.nixlore.dev>
In-Reply-To: <356761@nixpkgs.nixlore.dev>
References: <356761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356761#issuecomment-2481704663
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I was unclear. I see the following test failure on darwin on staging right now:

```
not ok 52 - fs_event_watch_delete_dir
# exit code 6
# Output from process `fs_event_watch_delete_dir`:
# Assertion failed in test/test-fs-event.c on line 154: `status == 0` (-24 == 0)
```

So it seems to be similarly affected at least by the third test. But we can handle that in a separate PR.
