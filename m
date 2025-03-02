From: "ZeroEcks" <ZeroEcks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencv/digikam: OpenCV modification to protobuf has disabled protobuf and broken facial recognition in digikam
Date: Sun, 02 Mar 2025 08:20:14 +0000
Message-ID: <386327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386327
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Digikam appears to run facial and object recognition however it does not work. Seemingly due to `opencv` not having protobuf support.

### Steps to reproduce

Open `digikam` (as of rev `6313551cd05425cd5b3e63fe47dbc324eabb15e4`) and observe log message attached below that indicates protobuf is not enabled with `opencv`.

### Expected behaviour

DNN tasks should work and digikam should not log the following log message.

### Screenshots

_No response_

### Relevant log output

```console
digikam.facedb: cv::Exception: OpenCV(4.11.0) /build/source/modules/dnn/src/onnx/onnx_importer.cpp:4042: error: (-2:Unspecified error) DNN/ONNX: Build OpenCV with Protobuf to import ONNX models in function 'readNetFromONNX'
```

### Additional context

Digikam on revision `774f4235ccff71e2318c76a58980d780e24c9e5b` works fine. No log message is output.

Since that revision, [opencv has had protobuf updated, and removed the `Protobuf_PROTOC_EXECUTABLE` flag ](https://github.com/NixOS/nixpkgs/commit/26d1630bae2ca44958a40ae81cf8de900738a163)

I have attempted to re-enable the opencv protobuf however I kept encountering segfaults in the build. I did however see log messages that seemed to indicate protobuf is not enabled on the build, but I am unable to find these logs in hydra to confirm. 

I believe the fix for this is likely some modification to the opencv package to ensure protobuf is enabled or digikam applying an override to ensure protobuf is built.

I attempted some simple modifications however most were met with segfaults in the compiler, and I am not experienced enough to work around these.

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4, NixOS, 25.05 (Warbler), 25.05.20250227.6313551`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/mipgp0fr3zlcihi4x7xb67v47yfxwcwh-source`

### Notify maintainers

opencv: @basvandijk

digikam is currently unmaintained :( 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/386327
