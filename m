From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: RFC: implement bcachefs-askpass
Date: Thu, 23 Nov 2023 08:50:57 +0000
Message-ID: <269396.c1824009788@nixpkgs.nixlore.dev>
In-Reply-To: <269396@nixpkgs.nixlore.dev>
References: <269396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269396#issuecomment-1824009788
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to derail the discussion into systemd initrd support discussion, so here just two things I noticed:
1. It's actually so much cleaner for the remote unlocking case compared to the shell hackery we had before. Now I can just copy the networkd configuration from the normal system into the initrd and all I have to do for zfs to unlock is `echo ${pw} | systemd-tty-ask-password-agent`, which will also kill the interactive prompt on the screen that asks for the password (Here is my migration: https://github.com/Mic92/dotfiles/commit/503dba35bbce55aa077cb334b64eb08840cf2f6d#diff-5bc10e0ffc9022d5ae336b07ab2e74988ba86f799852ce65eaa660688be515b4L48)
2. To implement it one can just create a normal systemd service and than later move it to the initrd (this is how zfs does it https://github.com/NixOS/nixpkgs/blob/eee4c95a6e4372d714ce968386d00bbcf466169c/nixos/modules/tasks/filesystems/zfs.nix#L115).

That being said it might make sense to have implementations for both initrd variants for transitioning, also it seems we are close to deprecate the script based ones, we also still have script-based networking as the default in NixOS.
