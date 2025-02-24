From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: screen: buffer overflows detected by FORTIFY_SOURCE, upstream dismissive
Date: Mon, 24 Feb 2025 19:15:19 +0000
Message-ID: <384835.c2679420562@nixpkgs.nixlore.dev>
In-Reply-To: <384835@nixpkgs.nixlore.dev>
References: <384835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384835#issuecomment-2679420562
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experiment: anything that requires sending more than one «component» causes the same bug. 

A look at the source code: in `attacher.c` the function `SendCmdMessage` uses `strncpy` in a suspicious manner (each next parameter starts further to the right in the buffer, but gets full `MAXPATHLEN` as the length cut-off)
