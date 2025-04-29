From: "zedseven" <zedseven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Tue, 29 Apr 2025 10:39:07 +0000
Message-ID: <303669.c2838278169@nixpkgs.nixlore.dev>
In-Reply-To: <303669@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#issuecomment-2838278169
X-GitHub-Login: zedseven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was a couple of months ago now, so I don't remember every step of the process, but I made temporary changes to Plover's code to locate the error. I saw that it was throwing an `UnknownExtra` error, but there wasn't any useful information online about it. I then looked for all usages of `gui_qt` in Plover's code, and saw the one in the Python package definition that looked a bit different from what I'd seen for other package definitions when I searched online. I removed the `[gui_qt]`, and the issue went away.

I'm still not sure why the issue occurs here, if it's a Python version problem, or something else.
