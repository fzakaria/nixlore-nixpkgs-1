From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: exit early if /dev/vhost-vsock isn't available
Date: Tue, 13 May 2025 09:13:52 +0000
Message-ID: <406455.c2875670531@nixpkgs.nixlore.dev>
In-Reply-To: <406455@nixpkgs.nixlore.dev>
References: <406455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406455#issuecomment-2875670531
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please add the information or example that users can simply add this attribute only in the driverInteractive sub attribute, so it's automatically only enabled for interactive runs. Many many people don't know about this because documentation readers are still rare.

I have to admit that I also fall under this in this case, but in my defence, I've been using the interactive driver since the Perl days, at least since ~2017 ;-)

Anyways, I pushed a change that does what you suggested, to throw an error if the non-interactive driver has this enabled. We may need to rethink this depending on how to proceed with #392117, but that's not a concern for now IMHO.

This is not a module-system style assertion since the module isn't in there (though... we could add it, but in the end it's the same as what I did right now, we need to throw an error before evaluating the relevant drvs. Perhaps as a follow-up, if you're interested?).

cc @r-vdp that also means that you actually can enable the SSH backdoor by default in your tests, by doing `interactive.sshBackdoor.enable = true;` (as documented in the manual as of this change).
