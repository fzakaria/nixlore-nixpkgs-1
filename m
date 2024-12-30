From: "Allmoz" <Allmoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken Botamusique Package by Pymumble Python Package Change
Date: Mon, 30 Dec 2024 07:10:48 +0000
Message-ID: <369315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369315
X-GitHub-Login: Allmoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Hi, https://github.com/NixOS/nixpkgs/commit/1fed23c9f6d15b8a9691fdf0b79e2fd713f4b59b seems to have broken the botamusique package since the repository it makes reference to seems to be based on pymumble 1.7 (pre-release) and not 1.6.1. 

The change made in https://github.com/azlux/pymumble/commit/ae905fbac467891d9ad8525519f5d03269ee8fcf#diff-b6d1179829297eb4e441ac6e346d96680ca58477686e18bd3eb693d8baddfb10R110 makes so that the attribute `sound_output` may now be `None`, and that alone is enough of a breaking change for botamusique since it assumes that it always is an object of  the `SoundOutput` type.

## Steps To Reproduce

Try to play any audio with the bot on a mumble server  ( not covered in the test )

## Expected behavior

The bot not to crash when it tries to play audio

## Notify maintainers

Hi @Stunkymonkey and @tjni,  :) hope I got it short and clear enough to be helpful. Not sure what the solution is in this case, since I don't know if pymumble 1.7 is needed for another packages.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369315
