From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] sbcl: remove patches, enable checks, allow overriding
Date: Sat, 03 Feb 2024 19:48:57 +0000
Message-ID: <262107.c1925439934@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107#issuecomment-1925439934
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news: I know why the test fails. Bad news: I have no idea why it works on your machine.

Basically when `:environment` is passed it is set then `execvp` is called. Yep, `PATH` is taken from the override environment which only contains a single intentionally-nonsense variable. `execvp` still tried `/bin` `/usr/bin` `/run/current-system/sw/bin` but none of these contain `env`.
