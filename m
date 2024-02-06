From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libpng
Date: Tue, 06 Feb 2024 10:21:34 +0000
Message-ID: <278130.c1929201384@nixpkgs.nixlore.dev>
In-Reply-To: <278130@nixpkgs.nixlore.dev>
References: <278130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278130#issuecomment-1929201384
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔 yes, I suppose such a race might be possible.  `xz` writing all that's needed into the pipe, then `tar` recognizing that it's the whole archive and finishing (and thus closing the pipe between them), then `xz` getting SIGPIPE and failing, even though it perhaps has nothing else to write.  When your CPUs are not fully utilized, `xz` would more likely manage to finish fast enough to avoid the signal.
