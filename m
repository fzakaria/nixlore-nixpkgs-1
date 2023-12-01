From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: sphinx disable test that is flaky on hydra
Date: Fri, 01 Dec 2023 22:51:22 +0000
Message-ID: <271525.c1836882953@nixpkgs.nixlore.dev>
In-Reply-To: <271525@nixpkgs.nixlore.dev>
References: <271525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271525#issuecomment-1836882953
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an excerpt of failure output that I got from the current nixos-unstable version of awscli2, just for reference:
```
=================================== FAILURES ===================================
_______________ test_connect_to_selfsigned_with_tls_verify_false _______________

app = <SphinxTestApp buildername='linkcheck'>

    @pytest.mark.sphinx('linkcheck', testroot='linkcheck-localserver-https', freshenv=True)
    def test_connect_to_selfsigned_with_tls_verify_false(app):
        app.config.tls_verify = False
        with https_server(OKHandler):
            app.build()
    
        with open(app.outdir / 'output.json', encoding='utf-8') as fp:
            content = json.load(fp)
>       assert content == {
            "code": 0,
            "status": "working",
            "filename": "index.rst",
            "lineno": 1,
            "uri": "https://localhost:7777/",
            "info": "",
        }
E       assert {'code': 0, '...neno': 1, ...} == {'code': 0, '...neno': 1, ...}
E         Omitting 4 identical items, use -vv to show
E         Differing items:
E         {'status': 'broken'} != {'status': 'working'}
E         {'info': "HTTPSConnectionPool(host='localhost', port=7777): Read timed out. (read timeout=0.05)"} != {'info': ''}
E         Use -v to get more diff

tests/test_build_linkcheck.py:629: AssertionError
```
The "read timed out" makes a race condition particularly suspect in my opinion. Anyways, I can't do the official review/approval but this LGTM.
