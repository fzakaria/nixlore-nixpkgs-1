From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zombietrackergps
Date: Fri, 23 May 2025 22:57:41 +0000
Message-ID: <410338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410338
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

When I try to build my new 25.05 system (with zombietrackergps package), I get this log error.


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/297669709

### Relevant log output

```console
> /nix/store/xp27d26k4ln8kmp9yrrzqpxlp9mz4wib-protobuf-21.12/include/google/protobuf/message_lite.h:205:16: note:     'virtual void google::protobuf::MessageLite::CheckTypeAndMergeFrom(const google::protobuf::MessageLite&)'
       >   205 |   virtual void CheckTypeAndMergeFrom(const MessageLite& other) = 0;
       >       |                ^~~~~~~~~~~~~~~~~~~~~
       > /nix/store/xp27d26k4ln8kmp9yrrzqpxlp9mz4wib-protobuf-21.12/include/google/protobuf/message_lite.h:465:20: note:     'virtual uint8_t* google::protobuf::MessageLite::_InternalSerialize(uint8_t*, google::protobuf::io::EpsCopyOutputStream*) const'
       >   465 |   virtual uint8_t* _InternalSerialize(
       >       |                    ^~~~~~~~~~~~~~~~~~
       > /build/marble-23.08.5/src/plugins/runner/osm/OsmPbfParser.cpp:123:16: error: cannot declare variable 'dense' to be of abstract type 'OSMPBF::DenseNodes'
       >   123 |     const auto dense = group.dense();
       >       |                ^~~~~
       > [ 83%] Building CXX object src/plugins/runner/gpx/CMakeFiles/TestTrack.dir/handlers/GPXrteptTagHandler.cpp.o
       > make[2]: *** [src/plugins/runner/osm/CMakeFiles/OsmPlugin.dir/build.make:213: src/plugins/runner/osm/CMakeFiles/OsmPlugin.dir/OsmPbfParser.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:10989: src/plugins/runner/osm/CMakeFiles/OsmPlugin.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 83%] Building CXX object src/plugins/runner/gpx/CMakeFiles/TestTrack.dir/handlers/GPXcmtTagHandler.cpp.o
       > [ 83%] Building CXX object src/plugins/runner/gpx/CMakeFiles/GpxPlugin.dir/handlers/GPXurlnameTagHandler.cpp.o
       > [ 83%] Building CXX object src/plugins/runner/gpx/CMakeFiles/TestTrack.dir/handlers/GPXlinkTagHandler.cpp.o
       > [ 83%] Building CXX object src/plugins/runner/gpx/CMakeFiles/TestTrack.dir/handlers/GPXurlTagHandler.cpp.o
       > [ 83%] Building CXX object src/plugins/runner/gpx/CMakeFiles/TestTrack.dir/handlers/GPXurlnameTagHandler.cpp.o
       > [ 83%] Linking CXX shared module GpxPlugin.so
       > [ 83%] Built target GpxPlugin
       > [ 83%] Linking CXX executable TestTrack
       > [ 83%] Built target TestTrack
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix log /nix/store/7dgamnh7fxbmqrhiijm5np3mx6qcs29b-marble-23.08.5.drv'.
error: 1 dependencies of derivation '/nix/store/mqcsrwp1p926j0g8r7q7w284b6sky3jh-zombietrackergps-1.15.drv' failed to build
error: 1 dependencies of derivation '/nix/store/813m0m462rnl99vkibhlpxckhk2zkbgi-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rf6l8jvsls6qfaamb8f1fhvnaf95sm7r-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/241ijkdf94vdmmf71byxakqrk2bxpzm3-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7vfyxxyh6ikvdv64g5hkz7dwxdhf2892-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n1r4w50zacbaq177d5m7fds5pg6rf7yj-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iw1cw4y729y2maihm303hx37yyh2jjk0-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7n5hp6pi10z893r4k2rcyp2kzif7xsj1-nixos-system-ThinkPadT470-Gnome-25.05.20250522.55d1f92.drv' failed to build
error: 1 dependencies of derivation '/nix/store/smlffrznrcqiavb87dr3amn9v31qgza6-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1y13n2mqqzb2mn56wpclmfx22jg558l7-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g98mqrcy4m7kyg0lzalcx167pgg7zacm-etc-pam-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s4zyrmd5s14rzl0974lx6b7lfhzw1ibs-set-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n0dhdzvjzvaj1jwr60yzw26v3gwl65ig-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k3aflsy1clgxs2n4vvf9mdhmkinl3k8m-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1h2csd9yrk61qsr3d2nvgs4pswm59swq-nixos-system-ThinkPadT470-25.05.20250522.55d1f92.drv' failed to build
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/2g8wdl6qgkpk9dhj9rir7zkf9nxnjqzw-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.90, NixOS, 25.05 (Warbler), 25.05.20250522.55d1f92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-pre20250118-0795280
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/thatoo/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/thatoo/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/thatoo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/thatoo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/thatoo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ip6k2lrwvbbplsqmhzvj5hhvf99ic3jp-lix-2.92.0-pre20250118-0795280/share`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/2g8wdl6qgkpk9dhj9rir7zkf9nxnjqzw-source`


### Notify maintainers

@Sohalt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410338
