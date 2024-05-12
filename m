From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Migrate python packages from nose to pynose
Date: Sun, 12 May 2024 12:51:17 +0000
Message-ID: <311054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311054
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nose` test runner will never run on Python 3.12, and we're replacing it with `pynose` instead. On top of that, packages relying on nose have largely been unmaintained and might be dead leafs or using another test framework entirely. It is also to be expected that they need to be converted to the PEP517 builder in the process of fixing them.

The following packages are in the `python3Packages` scope and should be addressed first. The final goal is the removal of `nose` and related packages.

- [x] bayespy https://github.com/NixOS/nixpkgs/pull/311489
- [ ] binwalk https://github.com/NixOS/nixpkgs/pull/311156
- [x] biopandas https://github.com/NixOS/nixpkgs/pull/313266
- [ ] blessings https://github.com/NixOS/nixpkgs/pull/311156
- [ ] boto
- [ ] cgroup-utils https://github.com/NixOS/nixpkgs/pull/311156
- [ ] chart-studio https://github.com/NixOS/nixpkgs/pull/311156
- [ ] citeproc-py https://github.com/NixOS/nixpkgs/pull/311156
- [x] cld2-cffi https://github.com/NixOS/nixpkgs/pull/313184
- [x] clint https://github.com/NixOS/nixpkgs/pull/314778
- [x] colormath https://github.com/NixOS/nixpkgs/pull/313342
- [x] cryptacular https://github.com/NixOS/nixpkgs/pull/311201
- [x] cufflinks https://github.com/NixOS/nixpkgs/pull/313159
- [x] django-nose https://github.com/NixOS/nixpkgs/pull/313333
- [x] django-sr https://github.com/NixOS/nixpkgs/pull/314800
- [x] doctest-ignore-unicode https://github.com/NixOS/nixpkgs/pull/313169
- [x] ecos https://github.com/NixOS/nixpkgs/pull/311349
- [ ] flaky https://github.com/NixOS/nixpkgs/pull/312260
- [x] flask-mail https://github.com/NixOS/nixpkgs/pull/314780
- [x] flask-principal https://github.com/NixOS/nixpkgs/pull/317167
- [x] forbiddenfruit https://github.com/NixOS/nixpkgs/pull/317170
- [x] gssapi https://github.com/NixOS/nixpkgs/pull/311072
- [x] globre
- [x] hdfs https://github.com/NixOS/nixpkgs/pull/317173
- [x] hdmedians https://github.com/NixOS/nixpkgs/pull/317195
- [x] hid https://github.com/NixOS/nixpkgs/pull/311056
- [x] hkdf https://github.com/NixOS/nixpkgs/pull/317197
- [x] htmllaundry https://github.com/NixOS/nixpkgs/pull/317200
- [x] iodata https://github.com/NixOS/nixpkgs/pull/324723
- [x] ipdbplugin https://github.com/NixOS/nixpkgs/pull/313263
- [x] iptools https://github.com/NixOS/nixpkgs/pull/317166
- [ ] ipy https://github.com/NixOS/nixpkgs/pull/324725
- [x] libvirt https://github.com/NixOS/nixpkgs/pull/313709
- [x] lockfile https://github.com/NixOS/nixpkgs/pull/311056
- [ ] mhcflurry
- [ ] mkl-service https://github.com/NixOS/nixpkgs/pull/324729
- [ ] mohawk https://github.com/NixOS/nixpkgs/pull/324732
- [ ] mygpoclient https://github.com/NixOS/nixpkgs/pull/324734
- [x] nanotime https://github.com/NixOS/nixpkgs/pull/311042
- [ ] nbmerge https://github.com/NixOS/nixpkgs/pull/324749
- [ ] nose3
- [x] nose-cov <s>https://github.com/NixOS/nixpkgs/pull/313182</s> https://github.com/NixOS/nixpkgs/pull/313476
- [x] nose-cprof https://github.com/NixOS/nixpkgs/pull/313269
- [ ] nose
- [x] nose-exclude https://github.com/NixOS/nixpkgs/pull/313483
- [x] nosejs https://github.com/NixOS/nixpkgs/pull/313163
- [ ] nose-pattern-exclude
- [x] nose-randomly https://github.com/NixOS/nixpkgs/pull/313621
- [ ] nose-timer
- [ ] nose-warnings-filters
- [x] nosexcover https://github.com/NixOS/nixpkgs/pull/313268
- [ ] ofxhome
- [ ] ofxtools
- [x] opuslib https://github.com/NixOS/nixpkgs/pull/311056
- [ ] paramz
- [ ] pid
- [ ] piep https://github.com/NixOS/nixpkgs/issues/311054#issue-2291320318
- [ ] preggy
- [ ] premailer
- [x] proboscis https://github.com/NixOS/nixpkgs/pull/313168
- [ ] ptable
- [x] pxml https://github.com/NixOS/nixpkgs/pull/311201
- [ ] pycdio
- [ ] pycontracts
- [x] pycron https://github.com/NixOS/nixpkgs/pull/313262
- [ ] pygatt
- [ ] pygeoip
- [ ] pynose
- [ ] pypass
- [ ] pypillowfight
- [ ] pyquaternion
- [ ] pysrt
- [ ] python-etcd
- [ ] python-hglib
- [x] pyzufall https://github.com/NixOS/nixpkgs/pull/311571
- [x] rarfile https://github.com/NixOS/nixpkgs/pull/311377
- [ ] rx
- [ ] safe
- [ ] sampledata
- [ ] scales
- [ ] selectors2
- [x] shouldbe https://github.com/NixOS/nixpkgs/pull/311072
- [ ] simplebayes
- [ ] spark-parser
- [x] sqlsoup https://github.com/NixOS/nixpkgs/pull/311370
- [ ] sure
- [ ] svgutils
- [ ] tempita
- [ ] theano https://github.com/NixOS/nixpkgs/pull/313148
- [ ] tissue
- [ ] traittypes
- [ ] trfl
- [ ] uncompyle6
- [ ] vxi11
- [ ] webassets
- [ ] webhelpers
- [x] xlwt https://github.com/NixOS/nixpkgs/pull/318498
- [ ] yanc
- [ ] yapf
- [ ] yarg
- [ ] zipstream

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311054
