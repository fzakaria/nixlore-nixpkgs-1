From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: add `--verbose` to build flags
Date: Fri, 31 May 2024 21:01:54 +0000
Message-ID: <312954.c2142973168@nixpkgs.nixlore.dev>
In-Reply-To: <312954@nixpkgs.nixlore.dev>
References: <312954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312954#issuecomment-2142973168
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see a reason for not allowing verbose outputs.

1. Slowing the build by cluttering the screen (or the log file attached to stdout/stderr);
   1. For each tool that uses Ninja
   2. Potentially for every tool that uses CMake or Meson
2. I am almost sure that screen output is problematic for build determinism

> which can be useful for debugging

Which does not warrant forcing it as a default for everyone...

> at least Debian and Fedora

1. Both are not source-based distros; the user is not expected to build things at them. I would take them with a grain of salt.
2. The Debian example you provided do not force the verbose over everyone. (The Fedora one looks like it does.)


Nice idea as an opt-in; but bad as forced-in.
