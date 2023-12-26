From: "bohanubis" <bohanubis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: add the ability to create an alsa ucm profile and send alsa hints to specific cards
Date: Tue, 26 Dec 2023 12:57:23 +0000
Message-ID: <276914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276914
X-GitHub-Login: bohanubis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem
context: https://discourse.nixos.org/t/needing-help-for-getting-custom-alsa-profiles-with-alsa-hints-to-work/37261
basically there is no way to add an alsa profile something like
````
[General]
auto-profiles = yes

[Mapping headphones]
device-strings= hw:0,2
channel-map = left,right
paths-output = behe-headphones
paths-input = analog-input-headphone-mic analog-input-headset-mic
priority = 20

[Mapping speaker]
device-strings= hw:0,0
channel-map = left,right
paths-output = behe-speaker
paths-input = analog-input-front-mic analog-input-rear-mic analog-input-internal-mic analog-input-dock-mic analog-input analog-input-mic analog-input-linein analog-input-aux analog-input-video analog-input-tvtuner analog-input-fm analog-input-mic-line analog-input-headphone-mic analog-input-headset-mic
priority = 18

[Profile help]
input-mappings = speaker headphones
output-mappings = speaker headphones
description = both_both_is_good
skip-probe = yes
priority = 100

.include 9999-custom.conf
````
in `/usr/share/alsa-card-profile/mixer/profile-sets/`
or alsa hints (I don't really know how to create them since I used hdajackretask when I was on arch but its broken on nix)

maintainers
@L-as 
@AndersonTorres 

so update
so that seems like an alsa config profile I guess and not a ucm one
but my stance is still there if I can't do this using ucm profile
(I have no idea how to test this or make a temporary directory or something to test my ucm profile so I have no idea if what I'm doing with acp profiles can be done using a ucm profile)
and there is still the problem of creating an alsa hint
adding the modprobe option part is easy since boot.extraModprobeConfig exists but I need to add stuff to /lib/firmware
so adding an option to automate this process would be nice to be hoenst at least the alsa hints like indep_hp=1

anyway I'm gonna tag pipewire maintainer cause well he probably knows more and this issue has been waiting for 3 days and well why not

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276914
