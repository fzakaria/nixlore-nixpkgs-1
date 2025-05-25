From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate various Python packages pinned to pre-2020 unstable commits
Date: Sun, 25 May 2025 17:49:33 +0000
Message-ID: <410837.c2907972949@nixpkgs.nixlore.dev>
In-Reply-To: <410837@nixpkgs.nixlore.dev>
References: <410837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410837#issuecomment-2907972949
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here comes the revdep list:
- [x] cashaddress
  - rev deps: [ iocsearcher ]
  - single use in https://github.com/malicialab/iocsearcher/blob/98129effe7245cfe5ae069fd46bd128912b167b4/iocsearcher/searcher.py#L541 - might be droppable upstream, needs a PR though
  - last release 2019 on pypi
  - repo: https://github.com/oskyk/cashaddress
  - last commit in 2019
- [ ] pyschemes
  - rev deps: [ vaa ]
  - uses are non-trivial
  - vaa -> deal -> icontract -> pylddwrap
  - function of pylddwrap arguably trivial (it just wraps `ldd` to give nicer output)
- [x] dpcontracts
  - rev deps: [ icontract ]
  - same dep chain as above, `pylddwrap` is the only leaf package depending on this.
- [ ] random-user-agent
  - rev deps: [ conkeyscan ]
  - usage in https://github.com/CompassSecurity/conkeyscan/blob/661c1fd5a6231faf337ba203506f93b41a283472/src/conkeyscan/conkeyscan.py#L18-L19
- [x] xlwt
  - rev deps: [ pytablewriter django-tables2 canmatrix pyexcel-xls odoo django-import-export visidata ]
  - probably needed by *something*
- [x] pydes
  - rev deps: [ nfcpy python-tds ytmdl ]
  - used in https://github.com/nfcpy/nfcpy/blob/8a195262fe86167845d282ba5bc9cdaadf6441c4/src/nfc/tag/tt2_nxp.py#L28
- [x] kinparse
  - rev deps: [ skidl ]
  - usage in https://github.com/devbisme/skidl/blob/cad164fa6ea6bfdd872c6bd9c90a99e40c39b62e/src/skidl/netlist_to_skidl.py#L10
- [x] ptable
  - rev deps: [ softlayer ]
- [x] sphinx-version-warning
  - rev deps: [ sphinx-hoverxref ]

All other packages have no revdeps
