From: "linnnus" <linnnus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd dependency cycles should be able to cause a build failure
Date: Fri, 16 May 2025 23:05:13 +0000
Message-ID: <360426.c2887819340@nixpkgs.nixlore.dev>
In-Reply-To: <360426@nixpkgs.nixlore.dev>
References: <360426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360426#issuecomment-2887819340
X-GitHub-Login: linnnus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to avoid grep -q since errors will not show up in the build log when using it, making it really awkward to look at a Hydra log of a build failure and seeing no output.

Have a look at the patch I just attached to my previous comment. It should (if it works) still show the output of the command. That part I'm pretty confident in.

> The whole /run thing would also still be present meaning we'd have to use the bubblewrap duct-tape anyway AFAICT.

The presence of `--root` would suggest to me that it would can be made to work without `/run` but I haven't tried it.

> Catching just ordering cycles also seems a bit underwhelming given that we could also catch other things (such as the one shown above), but you do have a point when it comes to simplicity.

No you're right; we should use all of `systemd-analyze`'s capabilities. Grepping is a super ugly solution anyways. I was mostly just trying to avoid the issues around `systemd-journald-audit.socket` but that should probably just be fixed upstream.
