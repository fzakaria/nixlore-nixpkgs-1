From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4cxx: 1.1.0 -> 1.2.0
Date: Wed, 17 Jan 2024 12:08:32 +0000
Message-ID: <278203.r1827155600@nixpkgs.nixlore.dev>
In-Reply-To: <278203@nixpkgs.nixlore.dev>
References: <278203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278203#pullrequestreview-1827155600
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

zkfuse produces some strange warnings on startup, but this was already the case before the update:

```
log4cxx: Could not read configuration file [log4cxx.properties]: IO Exception : status code = 2(No such file or directory)
log4cxx: Could not read configuration file [log4cxx.properties]: IO Exception : status code = 2(No such file or directory)
log4cxx: No appender could be found for logger (zkfuse).
log4cxx: Please initialize the log4cxx system properly.
```

With this update zkfuse no longer hangs after showing error messages, which seems like an improvement. I can't pin it to a specific change but there seem to be some recent threading/deadlock improvements https://github.com/apache/logging-log4cxx/pulls?q=is%3Apr+is%3Aclosed+thread /cc @ztzg

Reviewed-by: raboof <raboof@users.noreply.github.com>
