From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Support systemd initrd
Date: Fri, 01 Aug 2025 14:03:50 +0000
Message-ID: <291750.c3144702337@nixpkgs.nixlore.dev>
In-Reply-To: <291750@nixpkgs.nixlore.dev>
References: <291750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291750#issuecomment-3144702337
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I've researched that pretty extensively and concluded that that was already a problem for the ISO without systemd initrd, it was just less likely. The "hook" it uses just searches the initrd for a directory it thinks it should inject a udev rule file into, but whether or not it guesses the right one correctly basically depends on the order of the hash-addressed paths in the store, and the larger number of store paths in systemd initrd just makes it more likely for that to fail.

The only way to fix this is to adopt ventoy's custom protocol that lets the ISO implement ventoy support itself instead of relying on this broken "hook". I have a branch where I've implemented this but it requires a bunch of new code and I'm *not* happy about that

EDIT: To be clear, since researching this, I have encountered countless users who have the same problem with ventoy not working for this reason with the current ISO builds.
