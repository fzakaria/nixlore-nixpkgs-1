From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bug(wyoming-faster-whisper): ValueError: This CTranslate2 package was not compiled with CUDA support
Date: Mon, 09 Dec 2024 14:58:44 +0000
Message-ID: <363601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363601
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

As per title, `wyoming-faster-whisper` fails when the device is set to `cuda`. I believe in the dependencies that pull `CTraslate` we need to add support to CUDA devices.

## Steps To Reproduce

Steps to reproduce the behavior:
```
    faster-whisper = {
      servers."home" = {
        enable = true;
        uri = "tcp://127.0.0.1:${toString whisperPort}";
        model = "large-v3";
        device = "cuda";
        language = "en";
      };
    };
```
## Additional context
```
Dec 09 14:50:29 architect wyoming-faster-whisper[1253525]:   File "/nix/store/12my1jkd4gdmaipcq7qgfmn68frp0vws-python3.12-faster-whisper-unstable-2024-07-26/lib/python3.12/site-packages/faster_whisper/transcribe.py", line 145, in __init__
Dec 09 14:50:29 architect wyoming-faster-whisper[1253525]:     self.model = ctranslate2.models.Whisper(
Dec 09 14:50:29 architect wyoming-faster-whisper[1253525]:                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^
Dec 09 14:50:29 architect wyoming-faster-whisper[1253525]: ValueError: This CTranslate2 package was not compiled with CUDA support
Dec 09 14:50:29 architect systemd[1]: wyoming-faster-whisper-home.service: Main process exited, code=exited, status=1/FAILURE
Dec 09 14:50:29 architect systemd[1]: wyoming-faster-whisper-home.service: Failed with result 'exit-code'.
Dec 09 14:50:29 architect systemd[1]: wyoming-faster-whisper-home.service: Consumed 9.969s CPU time, 3G memory peak, 2.7G written to disk, 2.4G incoming IP traffic, 16.9M outgoing IP traffic.
```
## Metadata

## Notify maintainers

@happysalada
@mweinelt

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363601
