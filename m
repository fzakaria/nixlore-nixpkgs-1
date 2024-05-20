From: "pmorch" <pmorch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clash between awscli2 and ansible
Date: Mon, 20 May 2024 18:13:03 +0000
Message-ID: <284753.c2120956420@nixpkgs.nixlore.dev>
In-Reply-To: <284753@nixpkgs.nixlore.dev>
References: <284753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284753#issuecomment-2120956420
X-GitHub-Login: pmorch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it happens for any application that sets `PYTHONPATH` to include `urllib3` with a version > 2.0, so also when using e.g. `b orgmatic`. The workaround is to empty `PYTHONPATH`. So this works:

```shell
$ nix-shell -p borgmatic awscli2 --run 'PYTHONPATH= aws --version'                                                                                             
aws-cli/2.13.33 Python/3.11.8 Linux/6.1.87 source/x86_64.nixos.23 prompt/off
```
While it fails if not emptying `PYTHONPATH`:

```shell
$ nix-shell -p borgmatic awscli2 --run 'aws --version'
Traceback (most recent call last):
bla bla bla
ImportError: cannot import name 'DEFAULT_CIPHERS' from 'urllib3.util.ssl_' (/nix/store/0hh6mhg6giww0h1hccdhv1r07ks25x0k-python3.11-urllib3-2.0.7/lib/python3.11/site-packages/urllib3/util/ssl_.py)
```

And like @jDmacD noticed it works fine when the sequence is reversed:
```
$ nix-shell -p borgmatic awscli2 --run 'PYTHONPATH= aws --version'                                                                                             aws-cli/2.13.33 Python/3.11.8 Linux/6.1.87 source/x86_64.nixos.23 prompt/off
```

This is because urllib3 is included twice in `PYTHONPATH`. Here when the sequence is so `aws --version` works:

```
$ nix-shell -p awscli2 borgmatic --run 'echo $PYTHONPATH | sed "s/:/\\n/g" ' | grep urllib
/nix/store/d8l89g2afrgigca2sj63jx04vm1fbzwj-python3.11-urllib3-1.26.18/lib/python3.11/site-packages
/nix/store/0hh6mhg6giww0h1hccdhv1r07ks25x0k-python3.11-urllib3-2.0.7/lib/python3.11/site-packages
```

And so when the sequence is reversed (`nix-shell -p borgmatic awscli2`) version `2.0.7` comes before `1.26.18`, and `aws` fails when given `urllib3` version > 2.

Why does `nix-shell` even set `PYTHONPATH`? There is no way that is going to work with python applications with different dependency versions.

I thought this was what nix set out to fix!
