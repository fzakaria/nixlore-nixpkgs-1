From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-server: fix cross build
Date: Sun, 26 Jan 2025 22:01:57 +0000
Message-ID: <376982.r2574403869@nixpkgs.nixlore.dev>
In-Reply-To: <376982@nixpkgs.nixlore.dev>
References: <376982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376982#pullrequestreview-2574403869
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

cross output looks about the same as native output now.

note to seafile-server package maintainers (@greizgh @schmittlauch @melvyn2): `seafile-admin` on master is broken (uses an incompatible version of python), even before this PR:
```python
$ head -n16 $(nix-build -A seafile-server)/bin/seafile-admin
#!/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/bin/python
# coding: UTF-8
'''This is the helper script to setup/manage your seafile server
'''

import sys

####################
### Requires Python 2.6+
####################
if sys.version_info.major == 3:
    print 'Python 3 not supported yet. Quit now'
    sys.exit(1)
if sys.version_info.minor < 6:
    print 'Python 2.6 or above is required. Quit now'
    sys.exit(1)
```

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
