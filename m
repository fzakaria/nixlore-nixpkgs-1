From: "worldofgeese" <worldofgeese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libuv: 1.50.0 fails its test-suite on macOS, breaking nix-darwin builds
Date: Thu, 01 May 2025 07:37:29 +0000
Message-ID: <403235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403235
X-GitHub-Login: worldofgeese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`darwin-rebuild switch` fails because **`libuv-1.50.0` does not pass `run-tests` on Darwin**. This bubbles up and blocks every dependent derivation, ultimately aborting the system build.



### Steps to reproduce


Use [my Nix flake configuration](https://github.com/worldofgeese/fleek-nix-darwin)

```bash
nix flake update --flake ~/.local/share/fleek/ --debug && nix run nix-darwin -- switch --flake ~/.local/share/fleek
```

### Expected behaviour

Nix flake builds without error.

### Screenshots

_No response_

### Relevant log output

```console
nix run nix-darwin -- switch --flake ~/.local/share/fleek            
building the system configuration...
error: builder for '/nix/store/vsvz5jsnk4qblmp63m3fw3h620c6vj6b-libuv-1.50.0.drv' failed with exit code 2;
       last 25 log lines:
       > ok 340 - udp_send_and_recv
       > ok 341 - udp_send_immediate
       > ok 342 - udp_send_unix
       > ok 343 - udp_send_unreachable
       > ok 344 - udp_sendmmsg_error
       > ok 345 - udp_try_send
       > ok 346 - uname
       > ok 347 - unref_in_prepare_cb
       > ok 348 - utf8_decode1
       > ok 349 - utf8_decode1_overrun
       > ok 350 - walk_handles
       > ok 351 - watcher_cross_stop
       > ok 352 - we_get_signal
       > ok 353 - we_get_signal_one_shot
       > ok 354 - we_get_signals
       > ok 355 - we_get_signals_mixed
       > ok 356 - wtf8
       > FAIL: test/run-tests
       > ======================================================
       > 1 of 1 test failed
       > Please report to https://github.com/libuv/libuv/issues
       > ======================================================
       > make[1]: *** [Makefile:5728: check-TESTS] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-libuv-1.50.0.drv-0/source'
       > make: *** [Makefile:5993: check-am] Error 2
       For full logs, run 'nix-store -l /nix/store/vsvz5jsnk4qblmp63m3fw3h620c6vj6b-libuv-1.50.0.drv'.
error: 1 dependencies of derivation '/nix/store/pr0hybbsv4zrm8mslyf2dk5qkfpd7rcr-cmake-3.31.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1rs4b1v7y5rg2v3z9yszr703d683q6mi-python3.12-gevent-24.11.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/21bmlmbcaavndnhpp2qmzb393hz451lx-lix-2.92.0-pre20250118-0795280.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w5d9cgj8ksn6nlfm4i7r7ax51ay5ny7z-lz4-1.10.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z63q8h4jpfl8kq4zicifvfnk05jqzcs2-xxHash-0.8.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/22qx073g4n37njmlz5c3ha457ksk0hrn-nlohmann_json-3.11.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3qh103qpj1mys44hkbbhkah8xrfq7cpm-aws-sdk-cpp-1.11.448.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8r8k593zwpbg0qdkp2sqc61ggh0xyfkp-brotli-1.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8wfjvwvkhjrn8yylldfj0lq538z5s8b9-gtest-1.16.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c711x6aicj42ny8j4q55y76hz4wqy7qn-rapidcheck-0-unstable-2023-12-14.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v4d7mj7rsjx2l1667bkn8yg9h8hfz3zj-toml11-3.7.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v75mbp22wx97jcf82v9dkc1zi1r5f8wz-capnproto-1.0.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x9p5fcq6p0zwxbcr50f7xljfwqaai2gr-pegtl-3.2.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0vfkmglgr5b8nh134gf7hfnkdad9vj69-zlib-ng-2.2.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3s84v2rw7n6g2151lzpcaxsz0dd10748-aws-crt-cpp-0.29.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zmz3kzn5axrkir6qyyy49yran8n4l6s1-cargo-1.86.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vdkp4ypzhrxjzg7df31d2b9m2wwwnldz-rustc-1.86.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1hqf658zbxik4pqyw3bsw5z0y898yhhr-aws-c-cal-0.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6hnfw3vf4kkxzpfpzq0w3rklgbckydyg-aws-c-mqtt-0.11.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8rxrhb43zp5myzrfrj5f7k46n04v8pwp-aws-c-event-stream-0.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bkiiffjc8i8vn36b5vvxcm68sk759590-aws-c-auth-0.8.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fayazzs2hsgygpw4db8v40bnjz18wafv-aws-c-http-0.9.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ggy6l1n68rilffyg69zac9d82x6kfdr5-s2n-tls-1.5.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hndg8z4c4i9agaqab7ax0gdkiwpyrdil-aws-c-s3-0.7.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jxn6v31zwcyg2j2v05hbra844yli15ki-aws-c-io-0.15.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pzdljb9p21a3bbpjhhbqdzcgi1w1d353-aws-checksums-0.2.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sdg19rjilc6cj26rq4v9vgg9anb5jhax-aws-c-compression-0.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x2y2bi3k7zqmqdki5wm2yzmz7jxy92c7-aws-c-common-0.10.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hs8dxrbpp981mihqsvswcswm5n3csszn-re2-2024-07-02.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1dyndxykxiq9ibj845chwjjmdbwlnsjr-c-ares-1.34.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hmjyi3wr9hlnsx62877h0pld5qwdbnv7-aws-c-sdkutils-0.2.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/viqfpg8q78k8885i5hkdidpvx9cgmk6r-cargo-1.86.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/39sk79sdkyjwszzfmpgiwqi19bbd84n9-gbenchmark-1.9.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lz05smwggwanafppwgjnakxwak237xzr-abseil-cpp-20240722.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nqld5r8p9470x0jk93k5fylxk3z28v16-python3.12-execnet-2.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dhyxmzggvjiyj069z2b6idv3hs9s33ny-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xggjxxswyyc289x768nd1x9zdhs55sda-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rcg9f90drb7fcndr8z2rhxhhl9nqcyyd-darwin-rebuild.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x904a57b0lwvpmmwrw2lp7n7ls5h95xs-darwin-option.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hap137k92xan069xncj64y95d796ki7i-nix.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8kfmvpn5c38h1fllaacj2inq1j97qla0-org.nixos.nix-daemon.plist.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hcsw191sgylcklqdc9y9sqbl9hp0zhfw-activation-script.drv' failed to build
error: 2 dependencies of derivation '/nix/store/pq40z5jvvpjpvnb9p4d63i3yphyf84qa-rsync-3.4.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jclhblln6bzinf8axhhhfb9i3vh4wsph-curl-8.12.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/05rpk2rdr23d7n013mf3cdvgdc3ljy1h-options.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zi69zihxpr7ffhrk6k20mm171daqxzl9-git-2.49.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/frpichh1sbg08bm85z8i9nsn67258c7h-mdbook-0.4.48.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n24wdc64rlpklzf5i9vz23dqdxc7d7ki-mdbook-linkcheck-0.7.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8ip2s0cswdn7vxfzcmppim51q02a24g3-auditable-cargo-1.86.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qdja9wk20n6ma4xmk34g878h28nhc2fa-mdbook-0.4.48-vendor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/87jnbscg66gagywf2wzrkd6im404axzw-mdbook-linkcheck-0.7.7-vendor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w35a6jlwppgmxn25yah4iyx7ahz0zr26-rustc-wrapper-1.86.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7qyn61z1wn6zdm7gjnpcmkiqjifak3ya-python3.12-fb-re2-1.0.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2mx4x9i13vw3dkwyygzj7gfsnhdsf2kx-cargo-auditable-0.6.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3ki2g809vi7mp1pwblsn92rxvklmdyn4-auditable-cargo-1.86.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9cwbnslqyk568wv27kb2r7simiz86l8j-cargo-auditable-0.6.5-vendor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8sl2rz62wiw48wlf5wbc62jzvpl5qb1y-cargo-auditable-0.6.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6ipjs4d8r4c9i4azcgbdmq5p5s6f068f-python3-3.12.9-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pf3ww9xmm2qwwqm6xdc7ck3py4gbn0wz-python3.12-pytest-xdist-3.6.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9rabzi46cshrrjwv28kc336p9d3d4jp4-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kv63prqplgwxsr2q9jdh04f34ihl4ph1-launchd.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y99vxp9cp081y6k7dkbb2fn78fr0z4y7-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rliv5g4mfwwi3m60wn1baljds0bwm2yz-warp-3.3.31.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9x2ghz2d2lcg0bncqn5jxk5dxsccvm24-cargo-bootstrap-1.86.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/paavb1l16ly8ff75rjslyv5d8r2b9c7h-rustc-bootstrap-1.86.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/slm699h8v1jifcyp3k3swf8d3bvdkb8s-options.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mrvin68aqd2l6iizbyjcpha1f8qcj5wy-python3.12-hatch-vcs-0.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pwrpzg12wb97i5daj7803m4vkr2in3sl-mercurial-6.9.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/59mhhf05ic776339qvb3ryvdp9hngz3p-auditable-cargo-bootstrap-1.86.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1fb3m7fxy3qh1wk2712xb14d95m7b4k5-python3.12-sphinx-8.2.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vpwdm5b761v9ysilm29ggnpyaddks0hd-python3.12-requests-2.32.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1mhw1afzh9z8r1a5xgp2kks4h5f1f8jy-python3.12-mypy-1.15.0.drv' failed to build
error (ignored): error: cannot unlink '/private/tmp/nix-build-podman-desktop-1.18.0.drv-2/tmp.RAD7gSMiMN/v3/files': Directory not empty
error (ignored): error: cannot unlink '/private/tmp/nix-build-cmake-minimal-3.31.6.drv-4/cmake-3.31.6/Tests/RunCMake/file': Directory not empty
error: 3 dependencies of derivation '/nix/store/ydxk59skvq5jfjrr4pman1z81xp5i93l-darwin-system-25.05.4515dac.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.92.0-pre20250118-0795280
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/dktaohan/.config/nix/nix.conf:/Users/dktaohan/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/18bgwnnqsrdnsqqab889y1gwhg4f31rf-lix-2.92.0-pre20250118-0795280/share`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`

### Notify maintainers

No maintainers listed.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403235
