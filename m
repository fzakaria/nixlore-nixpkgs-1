From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: 25.1.3 -> 25.1.5
Date: Thu, 23 Jan 2025 21:45:39 +0000
Message-ID: <375772.c2611081479@nixpkgs.nixlore.dev>
In-Reply-To: <375772@nixpkgs.nixlore.dev>
References: <375772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375772#issuecomment-2611081479
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a screenshot 20 sec after `machine.wait_for_console_text("Note path '/home/alice/Notes' was now created.")`, before `machine.wait_for_text("Panel layout")`...

![QOwnNotes-Panel](https://github.com/user-attachments/assets/335c096e-4675-4d4d-98ab-989ef8d6b273)

The correct page is shown, but `Panel layout` is not detected... 😬

But `machine.wait_for_text("Note folder")` did work in the previous view:

![QOwnNotes-Welcome](https://github.com/user-attachments/assets/275142ca-3bb6-47a4-8792-3322d4f466b1)

Log:

```
...
(finished: waiting for Welcome to QOwnNotes to appear on screen, in 28.01 seconds)
machine: making screenshot /nix/store/2pif75xvl9hngcrdb58aalmyxwb328iy-vm-test-run-qownnotes/QOwnNot>
(finished: making screenshot /nix/store/2pif75xvl9hngcrdb58aalmyxwb328iy-vm-test-run-qownnotes/QOwnN>
(finished: subtest: Ensure QOwnNotes starts, in 28.09 seconds)
subtest: Finish first-run wizard
machine: waiting for Note folder to appear on screen
(finished: waiting for Note folder to appear on screen, in 14.34 seconds)
machine: sending key 'ret'
machine # Info: "Note path '/home/alice/Notes' doesn't exist yet and will be created." (:0, )
machine # Info: "Note path '/home/alice/Notes' was now created." (:0, )
(finished: sending key 'ret', in 0.01 seconds)
machine: waiting for Note path '/home/alice/Notes' was now created. to appear on console
(finished: waiting for Note path '/home/alice/Notes' was now created. to appear on console, in 0.00 >
machine: must succeed: sleep 20
(finished: must succeed: sleep 20, in 20.02 seconds)
machine: making screenshot /nix/store/2pif75xvl9hngcrdb58aalmyxwb328iy-vm-test-run-qownnotes/QOwnNot>
(finished: making screenshot /nix/store/2pif75xvl9hngcrdb58aalmyxwb328iy-vm-test-run-qownnotes/QOwnN>
machine: waiting for Panel layout to appear on screen
machine # [  918.220607] systemd[1]: Starting Cleanup of Temporary Directories...
machine # [  918.290060] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
machine # [  918.291382] systemd[1]: Finished Cleanup of Temporary Directories.
timeout reached; test terminating...
```
