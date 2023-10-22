From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: port catch-conflicts to importlib.metadata
Date: Sun, 22 Oct 2023 11:59:36 +0000
Message-ID: <262548.c1774074737@nixpkgs.nixlore.dev>
In-Reply-To: <262548@nixpkgs.nixlore.dev>
References: <262548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262548#issuecomment-1774074737
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example when building `privacyidea`.

#### Before

```
typeguard> pythonCatchConflictsPhase
typeguard> /nix/store/q2zpnf017gccs9w9mb0ikdqhkf0k5v82-catch_conflicts.py:1: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
typeguard>   import pkg_resources
typeguard> Found duplicated packages in closure for dependency 'sphinx': 
typeguard>   sphinx 5.3.0 (/nix/store/nscmi1vzj2m3sm99060pxw5fkl9vgd70-python3.10-sphinx-5.3.0/lib/python3.10/site-packages)
typeguard>   sphinx 5.3.0 (/nix/store/714459c1bxkb37gg2ymlxfla7zmzwgl6-python3.10-sphinx-5.3.0/lib/python3.10/site-packages)
typeguard> Found duplicated packages in closure for dependency 'Jinja2': 
typeguard>   Jinja2 3.1.2 (/nix/store/6h35a2gpvkxdkpz9cr8qxqd5j55i68kn-python3.10-Jinja2-3.1.2/lib/python3.10/site-packages)
typeguard>   Jinja2 2.11.3 (/nix/store/vxdr66nnzsmrqfnzs0z79rfm5q0v5n3y-python3.10-Jinja2-2.11.3/lib/python3.10/site-packages)
typeguard> Found duplicated packages in closure for dependency 'MarkupSafe': 
typeguard>   MarkupSafe 2.1.3 (/nix/store/7yqy0l90asl4i3pgg1h41wbq60qj1s95-python3.10-markupsafe-2.1.3/lib/python3.10/site-packages)
typeguard>   MarkupSafe 2.0.1 (/nix/store/px6gry8k8j0dqlmdypjh2mpdsnff3zpn-python3.10-markupsafe-2.0.1/lib/python3.10/site-packages)
typeguard> 
typeguard> Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```

#### After

```
typeguard> pythonCatchConflictsPhase
typeguard> Found duplicated packages in closure for dependency 'sphinx': 
typeguard>   'sphinx 5.3.0 (/nix/store/w95lvla01g513lvvcw4qapjcpsr50zb4-python3.10-sphinx-5.3.0/lib/python3.10/site-packages/sphinx-5.3.0.dist-info)'
typeguard>   'sphinx 5.3.0 (/nix/store/g646dzbadj7p4k3hmaimd7f5xz4z9410-python3.10-sphinx-5.3.0/lib/python3.10/site-packages/sphinx-5.3.0.dist-info)'
typeguard> Found duplicated packages in closure for dependency 'jinja2': 
typeguard>   'jinja2 3.1.2 (/nix/store/bp9v60r5cr4na4lgla87ssa05izsa56s-python3.10-Jinja2-3.1.2/lib/python3.10/site-packages/Jinja2-3.1.2.dist-info)'
typeguard>   'jinja2 2.11.3 (/nix/store/y0bml8r9qw4r1mv0apa4zx8lqwps39xq-python3.10-Jinja2-2.11.3/lib/python3.10/site-packages/Jinja2-2.11.3.dist-info)'
typeguard> Found duplicated packages in closure for dependency 'markupsafe': 
typeguard>   'markupsafe 2.1.3 (/nix/store/x7gbmq8465xa8w2178611pha5320v4ci-python3.10-markupsafe-2.1.3/lib/python3.10/site-packages/MarkupSafe-2.1.3.dist-info)'
typeguard>   'markupsafe 2.0.1 (/nix/store/nzspyk2mm36d2p5gx3wm65w3bw4jq1ai-python3.10-markupsafe-2.0.1/lib/python3.10/site-packages/MarkupSafe-2.0.1.dist-info)'
typeguard> 
typeguard> Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```
