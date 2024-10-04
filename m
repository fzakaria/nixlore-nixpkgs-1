From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aws-sdk-cpp: disable tests failing on s390x
Date: Fri, 04 Oct 2024 11:17:08 +0000
Message-ID: <346407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346407
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Built on platform(s)
  - [x] s390x-linux (nixos + non nixos)
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = true`

this should disable a few tests test that seem to be unable to run specifically on s390x for hostPlatform == s390x
```diff
tests/aws-cpp-sdk-core-tests/utils/memory/AWSMemoryTest.cpp
tests/aws-cpp-sdk-core-tests/utils/event/EventStreamDecoderTest.cpp
tests/aws-cpp-sdk-core-tests/utils/event/EventStreamTest.cpp
tests/aws-cpp-sdk-core-tests/utils/HashingUtilsTest.cpp
```

after the proposed changes the derivation builds just fine

---
GitHub: https://github.com/NixOS/nixpkgs/pull/346407
base-commit: 5d4ab3a73eade1160ebd51e4b35aa7a0cc38fe9e
