From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.infercnv: fixed build
Date: Fri, 19 Apr 2024 12:31:49 +0000
Message-ID: <300536.c2066472446@nixpkgs.nixlore.dev>
In-Reply-To: <300536@nixpkgs.nixlore.dev>
References: <300536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300536#issuecomment-2066472446
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's because one of it's dependencies is pulling in `findpython` and `findpython::find_python_cmd` is being executed. The correct fix is probably to patch `findpython` to fallback to python3 when not found in the environment.

When trying `findpython::find_python_cmd()` in an environment with just R and `{findpython}`, this is what I get:

```
> findpython::find_python_cmd()
[1] "/home/cbrunos/.pyenv/shims/python"
```

so it finds the python from my system. But if I add `python3` to the system:

```
> findpython::find_python_cmd()
[1] "/nix/store/7wz6hm9i8wljz0hgwz1wqmn2zlbgavrq-python3-3.11.8/bin/python"
```

isn't that the expected behaviour? I guess what's happening is that in the building sandbox, the system's python can't be found, hence why it should be made available.
