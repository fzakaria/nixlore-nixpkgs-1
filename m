From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages: get rid of uses of nose
Date: Fri, 12 Jul 2024 08:52:41 +0000
Message-ID: <326513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326513
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nose is [abandoned upstream](https://nose.readthedocs.io/en/latest/) and has caused us untold headaches recently (admittedly mostly unrelated to the code itself). We’ve stopped the bleeding by getting https://github.com/NixOS/nixpkgs/pull/325968 into staging thanks to the incredible work of @jchv, but it’s still broken on master and we ought to do some tidying up so we’re not dragging this around forever and perhaps even to unblock some stuff on master while the staging cycle progresses. Many packages don’t actually need nose any more, despite us including it in our dependency lists. Active upstreams should have already moved to pytest or something else. Some packages will have patches available; if we’re really feeling generous we could send patches to upstream ourselves. Others may be completely unmaintained packages that we could think about dropping.

**Please make sure to migrate packages to `pyproject = true;` when working on them.** Additionally, if the upstream is unmaintained, there are no significant reverse dependencies in‐tree or on [Wheelodex](https://www.wheelodex.org), and it requires patching or there is no particular reason to imagine we’d want to keep it, **consider just dropping the package**. For the same reasons we want to get rid of nose, we should take this as an opportunity to reduce future maintenance burden and drop broken, unused, or long‐obsolete packages.

@dotlambda has already done some great work on this – see https://github.com/NixOS/nixpkgs/pull/325847, https://github.com/NixOS/nixpkgs/pull/325872, https://github.com/NixOS/nixpkgs/pull/325885, and https://github.com/NixOS/nixpkgs/pull/326164 – but I thought it’d be good to have a master list of all affected packages so we can tackle it collectively. If you open a PR for one of these, please edit this issue to link it beside the relevant package(s).

## Already done

* [x] https://github.com/NixOS/nixpkgs/pull/348699 🎉
* [x] `adafruit-nrfutil` https://github.com/NixOS/nixpkgs/pull/327199
* [x] `aws-google-auth` https://github.com/NixOS/nixpkgs/pull/331352
* [x] `caffe` https://github.com/NixOS/nixpkgs/pull/343776
* [x] `cmake-lint` https://github.com/NixOS/nixpkgs/pull/327220
* [x] `docker-compose_1` https://github.com/NixOS/nixpkgs/pull/330907
* [x] `gixy` https://github.com/NixOS/nixpkgs/pull/330741
* [x] `grin` https://github.com/NixOS/nixpkgs/pull/330741
* [x] `hydrus` https://github.com/NixOS/nixpkgs/pull/343820
* [x] `ledger-autosync` https://github.com/NixOS/nixpkgs/pull/334202
* [x] `mackup` https://github.com/NixOS/nixpkgs/pull/327240
* [x] `mbutil` https://github.com/NixOS/nixpkgs/pull/334492
* [x] `onboard` https://github.com/NixOS/nixpkgs/pull/343785
* [x] `openlp` https://github.com/NixOS/nixpkgs/pull/330855
* [x] `python2Packages.more-itertools` https://github.com/NixOS/nixpkgs/pull/343822
* [x] `python3Packages.actdiag` https://github.com/NixOS/nixpkgs/pull/330396
* [x] `python3Packages.androguard` https://github.com/NixOS/nixpkgs/pull/330535
* [x] `python3Packages.apricot-select` https://github.com/NixOS/nixpkgs/pull/336133
* [x] `python3Packages.beaker` https://github.com/NixOS/nixpkgs/pull/327530
* [x] `python3Packages.biopandas` https://github.com/NixOS/nixpkgs/pull/330740
* [x] `python3Packages.blessings` https://github.com/NixOS/nixpkgs/pull/336152
* [x] `python3Packages.blockdiag` https://github.com/NixOS/nixpkgs/pull/330396
* [x] `python3Packages.boto` https://github.com/NixOS/nixpkgs/pull/343727
* [x] `python3Packages.braintree` https://github.com/NixOS/nixpkgs/pull/330290
* [x] `python3Packages.bx-python` https://github.com/NixOS/nixpkgs/pull/330744
* [x] `python3Packages.cassandra-driver` https://github.com/NixOS/nixpkgs/pull/330760
* [x] `python3Packages.cgroup-utils` https://github.com/NixOS/nixpkgs/pull/330287
* [x] `python3Packages.changefinder` https://github.com/NixOS/nixpkgs/pull/330311
* [x] `python3Packages.chart-studio` https://github.com/NixOS/nixpkgs/pull/330248
* [x] `python3Packages.citeproc-py` https://github.com/NixOS/nixpkgs/pull/330237
* [x] `python3Packages.clickhouse-driver` https://github.com/NixOS/nixpkgs/pull/330959
* [x] `python3Packages.clustershell` https://github.com/NixOS/nixpkgs/pull/336158
* [x] `python3Packages.deform` https://github.com/NixOS/nixpkgs/pull/328917
* [x] `python3Packages.django-crontab` https://github.com/NixOS/nixpkgs/pull/336225
* [x] `python3Packages.dm-control` https://github.com/NixOS/nixpkgs/pull/330869
* [x] `python3Packages.dodgy` https://github.com/NixOS/nixpkgs/pull/330761
* [x] `python3Packages.envs` https://github.com/NixOS/nixpkgs/pull/330762
* [x] `python3Packages.expiringdict` https://github.com/NixOS/nixpkgs/pull/326665
* [x] `python3Packages.flask-restful` https://github.com/NixOS/nixpkgs/pull/330876
* [x] `python3Packages.gocardless-pro` https://github.com/NixOS/nixpkgs/pull/326766
* [x] `python3Packages.habanero` https://github.com/NixOS/nixpkgs/pull/330768
* [x] `python3Packages.hkdf` https://github.com/NixOS/nixpkgs/pull/330769
* [x] `python3Packages.http-ece` https://github.com/NixOS/nixpkgs/pull/330771
* [x] `python3Packages.inotify` https://github.com/NixOS/nixpkgs/pull/330776
* [x] `python3Packages.isbnlib` https://github.com/NixOS/nixpkgs/pull/330773
* [x] `python3Packages.jsonable` https://github.com/NixOS/nixpkgs/pull/330777
* [x] `python3Packages.jupyter-contrib-nbextensions` https://github.com/NixOS/nixpkgs/pull/343797
* [x] `python3Packages.libgpuarray` https://github.com/NixOS/nixpkgs/pull/331841
* [x] `python3Packages.locationsharinglib` https://github.com/NixOS/nixpkgs/pull/330786
* [x] `python3Packages.lockfile` https://github.com/NixOS/nixpkgs/pull/343765
* [x] `python3Packages.mhcflurry` https://github.com/NixOS/nixpkgs/pull/347990 https://github.com/NixOS/nixpkgs/pull/348716
* [x] `python3Packages.mkl-service` https://github.com/NixOS/nixpkgs/pull/324729
* [x] `python3Packages.mohawk` https://github.com/NixOS/nixpkgs/pull/331838
* [x] `python3Packages.mongoengine` https://github.com/NixOS/nixpkgs/pull/334487
* [x] `python3Packages.mwtypes` https://github.com/NixOS/nixpkgs/pull/330805
* [x] `python3Packages.mwxml` https://github.com/NixOS/nixpkgs/pull/330805
* [x] `python3Packages.mygpoclient` https://github.com/NixOS/nixpkgs/pull/324734
* [x] `python3Packages.nbmerge` https://github.com/NixOS/nixpkgs/pull/324749
* [x] `python3Packages.neo` https://github.com/NixOS/nixpkgs/pull/330882
* [x] `python3Packages.nose-pattern-exclude` https://github.com/NixOS/nixpkgs/pull/330439
* [x] `python3Packages.nose-timer` https://github.com/NixOS/nixpkgs/pull/330535
* [x] `python3Packages.nose-warnings-filters` https://github.com/NixOS/nixpkgs/pull/330439
* [x] `python3Packages.nose-xunitmp` https://github.com/NixOS/nixpkgs/pull/330869
* [x] `python3Packages.nwdiag` https://github.com/NixOS/nixpkgs/pull/330396
* [x] `python3Packages.ofxhome` https://github.com/NixOS/nixpkgs/pull/327239
* [x] `python3Packages.ofxtools` https://github.com/NixOS/nixpkgs/pull/330866
* [x] `python3Packages.para` https://github.com/NixOS/nixpkgs/pull/330229
* [x] `python3Packages.paramz` https://github.com/NixOS/nixpkgs/pull/330865
* [x] `python3Packages.pastescript` https://github.com/NixOS/nixpkgs/pull/327246
* [x] `python3Packages.paver` https://github.com/NixOS/nixpkgs/pull/330858
* [x] `python3Packages.pid` https://github.com/NixOS/nixpkgs/pull/334761
* [x] `python3Packages.pkutils` https://github.com/NixOS/nixpkgs/pull/330741
* [x] `python3Packages.pprintpp` https://github.com/NixOS/nixpkgs/pull/330705
* [x] `python3Packages.preggy` https://github.com/NixOS/nixpkgs/pull/329978
* [x] `python3Packages.premailer` https://github.com/NixOS/nixpkgs/pull/348580 https://github.com/NixOS/nixpkgs/pull/330702
* [x] `python3Packages.prison` https://github.com/NixOS/nixpkgs/pull/330700
* [x] `python3Packages.prox-tv` https://github.com/NixOS/nixpkgs/pull/330699
* [x] `python3Packages.ptable` https://github.com/NixOS/nixpkgs/pull/330696
* [x] `python3Packages.pycdio` https://github.com/NixOS/nixpkgs/pull/330695
* [x] `python3Packages.pycontracts` https://github.com/NixOS/nixpkgs/pull/330791
* [x] `python3Packages.pydy` https://github.com/NixOS/nixpkgs/pull/336241
* [x] `python3Packages.pyexcel-ods` https://github.com/NixOS/nixpkgs/pull/330758
* [x] `python3Packages.pyexcel-xls` https://github.com/NixOS/nixpkgs/pull/330758
* [x] `python3Packages.pygatt` https://github.com/NixOS/nixpkgs/pull/332660 https://github.com/NixOS/nixpkgs/pull/330688
* [x] `python3Packages.pygeoip` https://github.com/NixOS/nixpkgs/pull/330509
* [x] `python3Packages.pygogo` https://github.com/NixOS/nixpkgs/pull/329989
* [x] `python3Packages.pygtfs` https://github.com/NixOS/nixpkgs/pull/330504
* [x] `python3Packages.pylacrosse` https://github.com/NixOS/nixpkgs/pull/330500
* [x] `python3Packages.pypass` https://github.com/NixOS/nixpkgs/pull/330222
* [x] `python3Packages.pypillowfight` https://github.com/NixOS/nixpkgs/pull/327214
* [x] `python3Packages.pyquaternion` https://github.com/NixOS/nixpkgs/pull/330459
* [x] `python3Packages.pyrfc3339` https://github.com/NixOS/nixpkgs/pull/330496
* [x] `python3Packages.pysrt` https://github.com/NixOS/nixpkgs/pull/330441
* [x] `python3Packages.pytest` https://github.com/NixOS/nixpkgs/pull/326541
* [x] `python3Packages.python-etcd` https://github.com/NixOS/nixpkgs/pull/330438
* [x] `python3Packages.python-fedora` https://github.com/NixOS/nixpkgs/pull/327169
* [x] `python3Packages.python-hglib` https://github.com/NixOS/nixpkgs/pull/330739
* [x] `python3Packages.python-mapnik` https://github.com/NixOS/nixpkgs/pull/330432
* [x] `python3Packages.pytimeparse` https://github.com/NixOS/nixpkgs/pull/330421
* [x] `python3Packages.pyutilib` https://github.com/NixOS/nixpkgs/pull/330759
* [x] `python3Packages.rauth` https://github.com/NixOS/nixpkgs/pull/330417
* [x] `python3Packages.rx` https://github.com/NixOS/nixpkgs/pull/336219
* [x] `python3Packages.safe` https://github.com/NixOS/nixpkgs/pull/330404
* [x] `python3Packages.sampledata` https://github.com/NixOS/nixpkgs/pull/330029
* [x] `python3Packages.scales` https://github.com/NixOS/nixpkgs/pull/348559 https://github.com/NixOS/nixpkgs/pull/334466
* [x] `python3Packages.scikit-fuzzy` https://github.com/NixOS/nixpkgs/pull/330854
* [x] `python3Packages.selectors2` https://github.com/NixOS/nixpkgs/pull/330024
* [x] `python3Packages.seqdiag` https://github.com/NixOS/nixpkgs/pull/330396
* [x] `python3Packages.shap` https://github.com/NixOS/nixpkgs/pull/336218
* [x] `python3Packages.simplebayes` https://github.com/NixOS/nixpkgs/pull/330018
* [x] `python3Packages.spark-parser` https://github.com/NixOS/nixpkgs/pull/330001
* [x] `python3Packages.sphinx-rtd-dark-mode` https://github.com/NixOS/nixpkgs/pull/330383
* [x] `python3Packages.sqlalchemy-mixins` https://github.com/NixOS/nixpkgs/pull/330493
* [x] `python3Packages.stytra` https://github.com/NixOS/nixpkgs/pull/336216
* [x] `python3Packages.sure` https://github.com/NixOS/nixpkgs/pull/330012
* [x] `python3Packages.svgutils` https://github.com/NixOS/nixpkgs/pull/330381
* [x] `python3Packages.telfhash` https://github.com/NixOS/nixpkgs/pull/330005
* [x] `python3Packages.tempita` https://github.com/NixOS/nixpkgs/pull/330855
* [x] `python3Packages.tissue` https://github.com/NixOS/nixpkgs/pull/330376
* [x] `python3Packages.traittypes` https://github.com/NixOS/nixpkgs/pull/330236
* [x] `python3Packages.trfl` https://github.com/NixOS/nixpkgs/pull/329976
* [x] `python3Packages.uncompyle6` https://github.com/NixOS/nixpkgs/pull/348013
* [x] `python3Packages.unicode-slugify` https://github.com/NixOS/nixpkgs/pull/329998
* [x] `python3Packages.uvcclient` https://github.com/NixOS/nixpkgs/pull/328041
* [x] `python3Packages.vxi11` https://github.com/NixOS/nixpkgs/pull/329994
* [x] `python3Packages.webassets` https://github.com/NixOS/nixpkgs/pull/348621 https://github.com/NixOS/nixpkgs/pull/334483
* [x] `python3Packages.webhelpers` https://github.com/NixOS/nixpkgs/pull/330399
* [x] `python3Packages.weboob` https://github.com/NixOS/nixpkgs/pull/330436
* [x] `python3Packages.wsme` https://github.com/NixOS/nixpkgs/pull/334472
* [x] `python3Packages.xlwt` https://github.com/NixOS/nixpkgs/pull/330217
* [x] `python3Packages.yanc` https://github.com/NixOS/nixpkgs/pull/329978
* [x] `python3Packages.yarg` https://github.com/NixOS/nixpkgs/pull/327170
* [x] `sasview` https://github.com/NixOS/nixpkgs/pull/336226
* [x] `svtplay-dl` https://github.com/NixOS/nixpkgs/pull/330741
* [x] `tarsnapper` https://github.com/NixOS/nixpkgs/pull/334462
* [x] `zk-shell` https://github.com/NixOS/nixpkgs/pull/333725

This was generated from staging commit 83881cb6e9b660cbca5241380c031ab2b69d6e1e with the following awful fish one‐liner: ``for pkg in (rg -l '\bnose3?\b' | rg -v '/(nose[23]?|cufflinks|enocean|jaconv|annoy|hdmedians|flaky|pycron|snapshottest|ssh-mitm|colour|influxdb)/|(python|cran)-(packages|aliases)\.nix' | sed 's|.*/\([^/]*\)/\([^/]*\)$|\1|'); rg "/$pkg"'[ \n{]' pkgs/top-level/python-packages.nix | awk '{print "python3Packages." $1}'; test $pipestatus[1] = 0 || rg "/$pkg"'[ \n{]' pkgs/top-level/all-packages.nix | awk '{print $1}'; test $pipestatus[1] = 0 || echo "$pkg"; end | sort -u | sed 's/^/* [ ] `/; s/$/`/'``; feel free to edit to update the list.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326513
