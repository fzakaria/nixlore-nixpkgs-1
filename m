From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-init: 23.3.1 -> 23.3.3
Date: Fri, 22 Dec 2023 00:21:44 +0000
Message-ID: <263271.c1867079745@nixpkgs.nixlore.dev>
In-Reply-To: <263271@nixpkgs.nixlore.dev>
References: <263271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263271#issuecomment-1867079745
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a arg parsing bug of this version: `--debug` will not work with subcommand `schema`. You will get the following error:
```bash
cloud-init --debug schema --config-file <file>
usage: /usr/bin/cloud-init [-h] [--version] [--file FILES] [--debug] [--force] {init,modules,single,query,features,analyze,devel,collect-logs,clean,status,schema} ...
/usr/bin/cloud-init: error: unrecognized arguments: --config-file <file>
```
Also some confused error message will show up if you miss args: `AttributeError: 'Namespace' object has no attribute 'action'`

This seems to be fixed in `23.4.daily-202312162035-4f60ff09~ubuntu22.04.1` but doesn't seem to be included in the version https://github.com/NixOS/nixpkgs/pull/273707 packed.
