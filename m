From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-viewer: Audio doesn't work
Date: Wed, 27 Nov 2024 01:57:42 +0000
Message-ID: <356839.c2502489979@nixpkgs.nixlore.dev>
In-Reply-To: <356839@nixpkgs.nixlore.dev>
References: <356839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356839#issuecomment-2502489979
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll give it a go, but won't have a chance until next week. (I haven't tried to use a local nixpkgs repo with flakes yet, so it will take what I hope is only 10 minutes of learning.)

---

In the meantime, I noticed that the steps to reproduce only seem to work one time after each reboot. After seeing the bug, if I close virt-viewer and start it again, audio *does* work. (The good news is that with the reboot, the bug does seem to be completely reproducible, as far as I can tell.)

Additionally, during this time when audio *is* working, when I ask the guest to hibernate (suspend-to-disk), I see two of the same error messages from above (one of each kind). Of course, at this time there's no audio playing, because the guest is going into hibernation. If I ask the guest to shut down instead of hibernate, I do not see the error messages in this case.

## Updated steps to reproduce

1. Reboot
1. Start virt-viewer and attempt to play audio in the guest
2. Observe the lack of audio and presence of error output
3. (Close virt-viewer, start it again, and note that the bug is no longer observable)

## Additional additional context
I am using pipewire. When the bug is active (i.e. audio should be playing but isn't), pavucontrol does not show virt-viewer in its playback tab like it normally would.
