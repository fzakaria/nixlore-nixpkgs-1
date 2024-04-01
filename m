From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.infercnv: fixed build
Date: Mon, 01 Apr 2024 22:12:19 +0000
Message-ID: <300536.c2030661084@nixpkgs.nixlore.dev>
In-Reply-To: <300536@nixpkgs.nixlore.dev>
References: <300536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300536#issuecomment-2030661084
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because one of it's dependencies is pulling in `findpython` and `findpython::find_python_cmd` is being executed. The correct fix is probably to patch `findpython` to fallback to python3 when not found in the environment.
