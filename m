From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib: (re-)export all `builtins` functions
Date: Sun, 25 Jan 2026 10:03:54 +0000
Message-ID: <369215.c3796366216@nixpkgs.nixlore.dev>
In-Reply-To: <369215@nixpkgs.nixlore.dev>
References: <369215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369215#issuecomment-3796366216
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that most pure functions are exported, how should we decide whether to export the impure ones as well? 

Idea: expose them in lib.impure, without an alias in the top-level. 

Callers have to write lib.impure.x explicitly. They shouldnt be surprised if they are missing in pure mode? 

Maybe there are some other solutions? 

Is there a standing issue, or are we trying to optimize ahead of time?

Following the argument that lib is the 'standard library' we should probably expose them. But we need clear communication and documentation.
