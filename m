From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gst_all_1.gst-plugins-bad: cannot compile with webrtc subpackage
Date: Fri, 07 Feb 2025 13:06:10 +0000
Message-ID: <380085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380085
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I cannot compile the `<gst/webrtc/webrtc.h>` with the pkg-config flags given by the [gstreamer documentation](https://gstreamer.freedesktop.org/documentation/webrtclib/index.html?gi-language=c), as it is failing to find the `<gst/sdp/sdp.h>` header file.

### Steps to reproduce

My Shell:
```nix
pkgs.mkShell {
        buildInputs = with pkgs;
          [
            pkg-config

            gst_all_1.gstreamer
            gst_all_1.gst-plugins-base
            gst_all_1.gst-plugins-good
            gst_all_1.gst-plugins-bad
            gst_all_1.gst-plugins-ugly
            gst_all_1.gst-editing-services
            gst_all_1.gst-plugins-rs
            gst_all_1.gst-libav
            gst_all_1.gst-vaapi
            gst_all_1.gst-rtsp-server
          ];
};
```
The following C snippet:
```c
#include <gst/webrtc/webrtc.h>

int
main (int argc, char *argv[])
{
    GstWebRTCICE* foo;

    return 0;
}
```
Does not compile with the following command in a devshell with :
```
gcc /tmp/test.c -o /dev/null `pkg-config --cflags --libs gstreamer-webrtc-1.0`
```
When installing the arch linux packages instead, then this works fine.

The workaround is to add the sdp package manually:
```
gcc test.c -o out `pkg-config --cflags --libs gstreamer-sdp-1.0 gstreamer-webrtc-1.0`
```
The workaround only works for this C example, [compiling golang with cgo to create bindings](https://github.com/go-gst/go-gst/actions/runs/13167617944/job/36751403683) still does not work.

### Expected behaviour

Compilation should work like the gstreamer docs describe

### Screenshots

_No response_

### Relevant log output
```console
In file included from /nix/store/10hp0q622i3n712j6cs5p20765py18bm-gst-plugins-bad-1.24.10-dev/include/gstreamer-1.0/gst/webrtc/webrtc.h:30:
/nix/store/10hp0q622i3n712j6cs5p20765py18bm-gst-plugins-bad-1.24.10-dev/include/gstreamer-1.0/gst/webrtc/rtcsessiondescription.h:24:10: fatal error: gst/sdp/sdp.h: No such file or directory
   24 | #include <gst/sdp/sdp.h>
      |
```
### Additional context

The `gstreamer-webrtc-1.0.pc` file states the dependency in requires private:
```
Requires: gstreamer-1.0 >=  1.24.0, gstreamer-base-1.0 >=  1.24.0
Requires.private: gstreamer-sdp-1.0 >=  1.24.0
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.4-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.7`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/wbartel/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@matthewbauer
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380085
