From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Python fix venv
Date: Sun, 24 Nov 2024 22:08:53 +0000
Message-ID: <358823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358823
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a continuation of #326094 by @mcdonc which is itself a continuation of #297628 by @cwp. I approached the disabling of the preamble differently than those two previous PRs, namely my solution relies on prefixing the preamble with a setting of the `NIX_PYTHON_IN_ENV` environment variable, which causes the preamble to disable itself and then delete the injected variable. This way it effectively deletes it, without having to do textual matching on python code. I've tested this using the following snippet:
```nix
let
  pkgs = import ./. {};
in
{
  env = (pkgs.python3.withPackages (ps: [ (ps.toPythonModule pkgs.meson) ps.zope-interface ]));
}
```
`result/bin/meson` is functional, so is `result/bin/python` in which `import zope.interface` and `import mesonbuild` works. `meson` itself also relies on Python while building, so it will catch any problems sooner. I'll next build pretalx and verify that works, though I doubt I managed to break that.

Furthermore I ran and verified the showcased commands from #297628 still work:
```shell
# build using a patched nixpkgs
$ nix-build   -I nixpkgs="$HOME/repos/nixpkgs"   -E '{pkgs ? import <nixpkgs> {}}: pkgs.python3.withPackages (ps: [ps.requests])'   -o fixed

/nix/store/qmfiqibns0z4zcl7xwk8awx3hpdr28ny-python3-3.12.7-env
# we can import packages from the nix environment and the venv
$ /nix/store/qmfiqibns0z4zcl7xwk8awx3hpdr28ny-python3-3.12.7-env/bin/python -m venv --system-site-packages fixed-venv
$ fixed-venv/bin/pip install six
Collecting six
  Using cached six-1.17.0-py2.py3-none-any.whl.metadata (1.7 kB)
Using cached six-1.17.0-py2.py3-none-any.whl (11 kB)
Installing collected packages: six
Successfully installed six-1.17.0

[notice] A new release of pip is available: 24.2 -> 24.3.1
[notice] To update, run: /home/main/repos/nixpkgs/fixed-venv/bin/python -m pip install --upgrade pip
$ fixed-venv/bin/python -c 'import six; import requests; print(six); print(requests)'
<module 'six' from '/home/main/repos/nixpkgs/fixed-venv/lib/python3.12/site-packages/six.py'>
<module 'requests' from '/nix/store/qmfiqibns0z4zcl7xwk8awx3hpdr28ny-python3-3.12.7-env/lib/python3.12/site-packages/requests/__init__.py'>

# sys.prefix matches sys.base_prefix, so it doesn't look like a venv
$ /nix/store/qmfiqibns0z4zcl7xwk8awx3hpdr28ny-python3-3.12.7-env/bin/python -c 'import sys; print(sys.base_prefix); print(sys.prefix)'
/nix/store/qmfiqibns0z4zcl7xwk8awx3hpdr28ny-python3-3.12.7-env
/nix/store/qmfiqibns0z4zcl7xwk8awx3hpdr28ny-python3-3.12.7-env

# this also works when python is invoked through a symlink
$ fixed/bin/python -c 'import sys; print(sys.base_prefix); print(sys.prefix)'
/home/main/repos/nixpkgs/fixed
/home/main/repos/nixpkgs/fixed

# the venv has sys.base_prefix set to the environment
$ fixed-venv/bin/python -c 'import sys; print(sys.base_prefix); print(sys.prefix)'
/nix/store/qmfiqibns0z4zcl7xwk8awx3hpdr28ny-python3-3.12.7-env
/home/main/repos/nixpkgs/fixed-venv
```
Finally finished the pretalx build
```python
#!/nix/store/sgj421xaafqqn3hf4592h6x61my5d0vc-python3-3.12.7/bin/python3
import sys;import site;import functools;import os;_nix_direct = os.environ.pop("NIX_PYTHON_IN_ENV", None) != "true";sys.argv[0] = '/nix/store/3yz5c8pkgvlkym382kq51d8r1pc7p425-pretalx-2024.3.1/bin/pretalx-manage' if _nix_direct else sys.argv[0];functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/3yz5c8pkgvlkym382kq51d8r1pc7p425-pretalx-2024.3.1/lib/python3.12/site-packages','/nix/store/g9pypn7jshk0as9b97lsjifr3yk81gq6-python3.12-beautifulsoup4-4.12.3/lib/python3.12/site-packages','/nix/store/0nniy78lhb1826x0vmx0jcrhv323k526-python3.12-chardet-5.2.0/lib/python3.12/site-packages','/nix/store/0jig3pyigz38vrs3zxbm99j92fqcyy88-python3.12-soupsieve-2.6/lib/python3.12/site-packages','/nix/store/nmwwwbm7ha79vlws7l3nqya22dfapcsk-python3.12-bleach-6.1.0/lib/python3.12/site-packages','/nix/store/lnmn549dzixbc65sf0y2w7dl4lf3mfkq-python3.12-html5lib-1.1/lib/python3.12/site-packages','/nix/store/z5xyw19hwgdz2p5rjhn14n02sz1w96z2-python3.12-six-1.16.0/lib/python3.12/site-packages','/nix/store/l8qzd3cbc3amabnqq8gxsyvd3bk7j55k-python3.12-webencodings-0.5.1/lib/python3.12/site-packages','/nix/store/yv9xxf8bi7iwxjhpzdxk086fi98cs0mx-python3.12-packaging-24.1/lib/python3.12/site-packages','/nix/store/36hwvzrpqqjb3fd8j8cf8d0q0apzsi0n-python3.12-setuptools-75.1.1/lib/python3.12/site-packages','/nix/store/n5aldd4jpbafmihlx9hsvsxzb84aqwjk-python3.12-celery-5.4.0/lib/python3.12/site-packages','/nix/store/am6imv5i0vij26faxb40jr3xzyml9x4a-python3.12-billiard-4.2.1/lib/python3.12/site-packages','/nix/store/2f6hnhxwyins7k9fh5i71scxkajf65l1-python3.12-click-8.1.7/lib/python3.12/site-packages','/nix/store/khdkv8qvksyzg56dablrkp60gin9242a-python3.12-click-didyoumean-0.3.1/lib/python3.12/site-packages','/nix/store/wf0hnrbvif63wxq641h1x4n5vp8l41ln-python3.12-click-plugins-1.1.1/lib/python3.12/site-packages','/nix/store/mchm2mxss2dasfr4ngk7wka0wrffqgri-python3.12-click-repl-0.3.0/lib/python3.12/site-packages','/nix/store/xgs8vzv400r5h7na2a8cd00wp1cm12wc-python3.12-prompt-toolkit-3.0.48/lib/python3.12/site-packages','/nix/store/807sy4s5c5l5jqvb3nnnzl3nq0w6kp53-python3.12-wcwidth-0.2.13/lib/python3.12/site-packages','/nix/store/kadi13ybmb9si58fqixkrgx0cmlrqc72-python3.12-kombu-5.4.2/lib/python3.12/site-packages','/nix/store/ljn3hbgyvvf6jnpv8r1f10zx89f97kzk-python3.12-amqp-5.3.0/lib/python3.12/site-packages','/nix/store/fmg8xdajni97g2xhfi50q8g0gjgki4kd-python3.12-vine-5.1.0/lib/python3.12/site-packages','/nix/store/8mmgi8p1bfl3dwfgc8j8k9wcgrk7i5rg-python3.12-tzdata-2024.2/lib/python3.12/site-packages','/nix/store/88ifl2q4ijqqm07wwczpzdli03y3mv0d-python3.12-python-dateutil-2.9.0.post0/lib/python3.12/site-packages','/nix/store/56fwsb83qdd7gvn2qz1p6k7xknzi3fjg-python3.12-css-inline-0.14.1/lib/python3.12/site-packages','/nix/store/56q8w9nfc71yhlbxzfkyjp6hfcf9nh3j-python3.12-csscompressor-0.9.5/lib/python3.12/site-packages','/nix/store/dxghmhggk8pxg2bwk9kaq1kva1c60f3m-python3.12-cssutils-2.11.1/lib/python3.12/site-packages','/nix/store/pbpvrm98hrnhrrnz1p843i6bhyj4bbxw-python3.12-more-itertools-10.5.0/lib/python3.12/site-packages','/nix/store/4cs5cm14lzjva9dp6vir9m8bp8kqsd4n-python3.12-defusedcsv-2.0.0/lib/python3.12/site-packages','/nix/store/09a3yg7q24h1004lgj6b23aq63iq02yk-python3.12-defusedxml-0.8.0rc2/lib/python3.12/site-packages','/nix/store/zzy9k9fjk5bxp94rpq6n2sk4dyacrvlr-python3.12-django-5.1.4/lib/python3.12/site-packages','/nix/store/0xiw6nnp33sk7y9w5l4ff6bf46wws892-python3.12-asgiref-3.8.1/lib/python3.12/site-packages','/nix/store/k2xvdcl7wqw5gmilscrskvigwysd5hdd-python3.12-typing-extensions-4.12.2/lib/python3.12/site-packages','/nix/store/2qn6qgkbahbpyfpl7vjhc7xha0nrmky9-python3.12-sqlparse-0.5.1/lib/python3.12/site-packages','/nix/store/9iv0b2kanmmhb107fpny6jg1kcalcbhs-python3.12-django-bootstrap4-3.0.0/lib/python3.12/site-packages','/nix/store/jkalw45pfyfissmi21gpwgjp5fa06lp6-python3.12-django-compressor-4.5.1/lib/python3.12/site-packages','/nix/store/v7cp70zhbsjk10mkiqz9jfcad8gsv3qv-python3.12-calmjs-3.4.4/lib/python3.12/site-packages','/nix/store/qks5lsc690177xwlgk5ga59r1lgkpgh0-python3.12-calmjs-parse-1.3.2/lib/python3.12/site-packages','/nix/store/rzsii0fymgiik7dk7jing39lk6kx4v9v-python3.12-ply-3.11/lib/python3.12/site-packages','/nix/store/0fmczj65nmzzbmkgi0qa4p03zg6mmp4s-python3.12-calmjs-types-1.0.1/lib/python3.12/site-packages','/nix/store/zpmikliwi833ial4qalhzbj46qw0b928-python3.12-django-appconf-1.0.6/lib/python3.12/site-packages','/nix/store/72y9cqdfrvvd1p61ggi272jcz1qj3jhh-python3.12-jinja2-3.1.4/lib/python3.12/site-packages','/nix/store/7aqf4095ccvhyy07zvhy155bgmwvf50h-python3.12-markupsafe-3.0.2/lib/python3.12/site-packages','/nix/store/ka93h814ll654b9ax7g8fm3mb9rgq48p-python3.12-rcssmin-1.1.2/lib/python3.12/site-packages','/nix/store/3wq6sy7q0mjlrzba6agy7j80wbb56mc1-python3.12-rjsmin-1.2.2/lib/python3.12/site-packages','/nix/store/z2g50pf9wi7p59d910l8g0caspdgj1an-python3.12-django-context-decorator-1.6.1/lib/python3.12/site-packages','/nix/store/5g424biq7j19plcjwf8n87n3cb5im973-python3.12-django-countries-7.6.1/lib/python3.12/site-packages','/nix/store/5v5njrcj5ycscpc2p1bw6ya13bcpj14r-python3.12-django-csp-3.8/lib/python3.12/site-packages','/nix/store/w6ggsahavr20ysnhrisy8nxb2bc6v78w-python3.12-django-filter-24.3/lib/python3.12/site-packages','/nix/store/5r7bx7lcdghdhzx9wp47f5mkz06apgpx-python3.12-django-formset-js-improved-0.5.0.3/lib/python3.12/site-packages','/nix/store/crcfbviqnx4mc0gb48a3s670jzkzxz82-python3.12-django-jquery-js-3.1.1/lib/python3.12/site-packages','/nix/store/ks0408s6n8gvgm84nw5pa281vbvwlv43-python3.12-django-formtools-2.5.1/lib/python3.12/site-packages','/nix/store/4my9wa7zs6525n51c87c6j0cxgdfgzjf-python3.12-django-hierarkey-1.2.0/lib/python3.12/site-packages','/nix/store/5cx0g08r87khn5qv1npm98mzwxdilxqi-python3.12-django-i18nfield-1.9.4/lib/python3.12/site-packages','/nix/store/mmiz6av057pcdrnxprcly7x8phxqs6av-python3.12-django-libsass-0.9/lib/python3.12/site-packages','/nix/store/sg80plxwdg1pb68kfipja6zyb28yvd0h-python3.12-libsass-0.23.0/lib/python3.12/site-packages','/nix/store/hifncj0mwbla99l9i2d0138zn8dv8fsk-python3.12-django-scopes-2.0.0/lib/python3.12/site-packages','/nix/store/aynggq0swz36gy0q0nvnm2vv85k98cgb-python3.12-djangorestframework-3.15.2/lib/python3.12/site-packages','/nix/store/cbwdx15dyf3hc01zq5vd2ga0as85l862-python3.12-pygments-2.18.0/lib/python3.12/site-packages','/nix/store/15wgkzznnpj8cxz7r740gjw81da06k8m-python3.12-markdown-3.7/lib/python3.12/site-packages','/nix/store/wfpxnh13qvxx8s9p2wmnrii3wpwgg3gh-python3.12-pillow-11.0.0/lib/python3.12/site-packages','/nix/store/gbalrvbpp20d7x0y4dwm7315kpfc5cyv-python3.12-publicsuffixlist-1.0.2.20241216/lib/python3.12/site-packages','/nix/store/ky8wr9vpmjzwzkj6q223w6z3rlci4dxb-python3.12-qrcode-8.0/lib/python3.12/site-packages','/nix/store/0q7n7q1nzgjzzq9gr4dpzd4wpj56g3k6-python3.12-reportlab-4.2.4/lib/python3.12/site-packages','/nix/store/ki99ygiww9ysrgd43ldf2hrl3vcdz379-python3.12-requests-2.32.3/lib/python3.12/site-packages','/nix/store/fqvnx9hqgbni28f6zk6fvvkmkpza60jf-python3.12-brotlicffi-1.1.0.0/lib/python3.12/site-packages','/nix/store/617bxjm79kjy1r23lwvdznfmp56b49w2-python3.12-cffi-1.17.1/lib/python3.12/site-packages','/nix/store/xlhls6i03f5k1dls45hn996xxsc5pd6m-python3.12-pycparser-2.22/lib/python3.12/site-packages','/nix/store/n3fs1vqfgqk0lpy8zh7b3ik18d29rf7p-python3.12-certifi-2024.08.30/lib/python3.12/site-packages','/nix/store/xkqhhzrfvyn8iyqa27441jzly8n2k3vq-python3.12-charset-normalizer-3.3.2/lib/python3.12/site-packages','/nix/store/8gh5fsdfznvcz1znpapqk95gfjmf992c-python3.12-idna-3.10/lib/python3.12/site-packages','/nix/store/sdrsnagvifpblm5xck3lkv6jm9p415cg-python3.12-urllib3-2.2.3/lib/python3.12/site-packages','/nix/store/fd3px25yz7x5i8rmacw5mzinjh794ilw-python3.12-rules-3.5.0/lib/python3.12/site-packages','/nix/store/7ybn94vzjylb1z8bgcbmmjr6hmxvjzpl-python3.12-urlman-2.0.1/lib/python3.12/site-packages','/nix/store/nrbfjn683x0fsyif7d0vqn7r22cf8w7p-python3.12-vobject-0.9.8/lib/python3.12/site-packages','/nix/store/v4c1s4ri7arqxmdf4ixajr5fhlpl0k5l-python3.12-pytz-2024.2/lib/python3.12/site-packages','/nix/store/v2bqf42l79qmn2s6s9khr5b2gml9v0an-python3.12-whitenoise-6.7.0/lib/python3.12/site-packages','/nix/store/y5cs49vdy44qkh4p1j0yq9502yxcq0ji-python3.12-brotli-1.1.0/lib/python3.12/site-packages','/nix/store/6wmqafwc1ich4bi2f1c23vk9rmy42qgp-python3.12-zxcvbn-4.4.28/lib/python3.12/site-packages','/nix/store/1pps8i6s7d33zd6q4y2k013jlln4cprh-python3.12-lxml-5.3.0/lib/python3.12/site-packages','/nix/store/m3r72j60scvbpp0vin7gs5mgvi8128yl-python3.12-argon2-cffi-23.1.0/lib/python3.12/site-packages','/nix/store/bi8pa87078xgdirbckqav447jgafwxax-python3.12-argon2-cffi-bindings-21.2.0/lib/python3.12/site-packages'], site._init_pathinfo()) if _nix_direct else None;
import os
import sys

if __name__ == "__main__":
    os.environ.setdefault("DJANGO_SETTINGS_MODULE", "pretalx.settings")

    from django.core.management import execute_from_command_line

    execute_from_command_line(sys.argv)
```
and it also launches

---
GitHub: https://github.com/NixOS/nixpkgs/pull/358823
base-commit: dcc663abb858568045b6304f674486e8fcfe06da
