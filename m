From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] databricks-cli: 0.237 -> 0.243
Date: Wed, 12 Mar 2025 15:00:29 +0000
Message-ID: <388951.c2718187578@nixpkgs.nixlore.dev>
In-Reply-To: <388951@nixpkgs.nixlore.dev>
References: <388951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388951#issuecomment-2718187578
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the `uv` and fix the following issue with `uv` trying to create a venv in root, now I got this
```
  × Could not read ELF interpreter from any of the following paths: /bin/sh, /usr/bin/env, /bin/dash, /bin/ls
```
Probably something related to NixOS's binary stuff complications. For now I don't see how I can fix it except skipping the whole `github.com/databricks/cli/libs/python` test
