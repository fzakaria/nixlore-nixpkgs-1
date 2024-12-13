From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Fri, 13 Dec 2024 14:19:54 +0000
Message-ID: <360893.c2541564446@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2541564446
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually have the same failures ofborg has on my end. It appears that for the normal `adaptivecpp`  build, the interpreter directives `!#/usr/bin/env python` do not get automatically changed to some nix path. When building `adaptivecppWithRocm` I get these messages at the end of the build
```
patching script interpreter paths in /nix/store/8373mglfq1n3zz4pf61qd3350zvx3mpq-adaptivecpp-24.06.0
/nix/store/8373mglfq1n3zz4pf61qd3350zvx3mpq-adaptivecpp-24.06.0/lib/cmake/OpenSYCL/syclcc-launcher: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3"
/nix/store/8373mglfq1n3zz4pf61qd3350zvx3mpq-adaptivecpp-24.06.0/lib/cmake/hipSYCL/syclcc-launcher: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3"
/nix/store/8373mglfq1n3zz4pf61qd3350zvx3mpq-adaptivecpp-24.06.0/lib/cmake/AdaptiveCpp/syclcc-launcher: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3"
/nix/store/8373mglfq1n3zz4pf61qd3350zvx3mpq-adaptivecpp-24.06.0/bin/acpp: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3"
/nix/store/8373mglfq1n3zz4pf61qd3350zvx3mpq-adaptivecpp-24.06.0/bin/syclcc: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3"
/nix/store/8373mglfq1n3zz4pf61qd3350zvx3mpq-adaptivecpp-24.06.0/bin/syclcc-clang: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3"
```
but when building the normal `adaptivecpp`, these messages are absent.
I assume that the rocm packages include python somewhere, triggering this autoreplacement. I added `python3` to the buildInputs of `adaptivecpp`, which caused the interpreter paths to get auto-changed, and now my tests build and run fine.

Edit:
forgot to mention: without the changed interpreter path, the resulting binaries of the `adaptivecpp` derivation cannot run on their own and require the user to provide some python. At least for me.
```
$ result/bin/acpp
/usr/bin/env: ‘python3’: No such file or directory

$ nix-shell -p python3 --run "result/bin/acpp"
acpp [AdaptiveCpp compilation driver], Copyright (C) 2018-2024 Aksel Alpay and the AdaptiveCpp project
  AdaptiveCpp version: 24.06.0
  Installation root: /nix/store/3lygkianckvd07brsfjdqd5ijcrgzyz5-adaptivecpp-24.06.0
<more output>
```
