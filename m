From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Thu, 25 Jan 2024 11:36:56 +0000
Message-ID: <280279.c1909992612@nixpkgs.nixlore.dev>
In-Reply-To: <280279@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#issuecomment-1909992612
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imincik Thank you for the review. I  addressed your change requests except for `withJava ? false`. I currently wait for the ofBorg results and fix issues if any.. I appreciate the attention paid to the closure size. However, I think I have convincing arguments to build with Java support by default:

* GDAL ships with a lot of possible integraitons; from what I can see, they are mostly build automatically when the deps are found. For example, the nix package definition adds `cfitsio`, `brunsli`, `cryptopp`, `geos`, etc. as dependencies which in turn enables the usage of these libraries. Python bindings are built by default if python is found and `python3` is yet another dependency provided in `gdal`'s package definition. Why treat Java differently? Just because it came late to the party? I feel like `useJava ? (!useMinimalFeatures)` would be a good compromise here.
* The first package merged into `nixpkgs` that uses the GDAL java bindings will have to use `gdal.override { withJava = true; }` which will actually render the size argument obsolute since it will essentially force the existence 3 gdal packages: 
   * "full gdal (with Java, not build by default)",
   * "full gdal (without Java, build by default)", 
   * and "minimal gdal (build by default)".
* Any packages that uses the non-default-gdal-with-Java derivation needs to build gdal (which is actually quite time-consuming.
* The test code I added will fail by default, so
  * either I remove the test code which means I'd contribute non-tested code. Future maintainers will have to make sure the building of the Java bindings works
  * or I simply use `gdal.override { withJava = true; }` which creates a new package solely for the test (see my 2nd argument).

Please consider this carefully. As I mentioned [above](https://github.com/NixOS/nixpkgs/pull/280279#issuecomment-1898133140), I plan to use gdal-with-Java-bindings rather soon.
