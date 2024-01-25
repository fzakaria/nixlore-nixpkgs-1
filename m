From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Thu, 25 Jan 2024 06:17:09 +0000
Message-ID: <275701.c1909424075@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-1909424075
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@3541 Thanks for testing that out. I've reproduced your scenario. Damn. It looks like --inherit-argv0 isn't quite what we want. When running python via the path, I guess it's setting argv[0] to `python` rather than the full path, and then python expands out to the the target executable rather than the wrapper. What we want is to always pass in the path of the wrapper. 🤔
