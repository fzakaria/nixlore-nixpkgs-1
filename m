From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.findpython: add nixpkgs python to list of python_cmds
Date: Tue, 11 Mar 2025 08:13:53 +0000
Message-ID: <387365.c2713097813@nixpkgs.nixlore.dev>
In-Reply-To: <387365@nixpkgs.nixlore.dev>
References: <387365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387365#issuecomment-2713097813
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be better to patch findpython to fallback to nixpkgs python rather than propagateing python. Looking at https://github.com/trevorld/findpython/blob/1fe9742d212f5571bcae07958ca30c4d4c150352/R/find_python_cmd.r#L121, could probably add the python from nixpkgs there.

confirm this works and also fixes #300536 without needing to add python and propagating it. If the user adds python explicitely to a shell though, then `findpython` is able to find it as well:

```
> findpython::find_python_cmd()
[1] "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/bin/python"
> findpython::is_python_sufficient(findpython::find_python_cmd())
[1] TRUE
```
