From: "bestlem" <bestlem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Wed, 21 May 2025 19:15:56 +0000
Message-ID: <395169.c2898974003@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2898974003
X-GitHub-Login: bestlem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a note for the curious, now that Sequoia 15.5 is out: re-enabling native compilation still causes the same issue.

It won't be fixed by any Apple release as the issue is that Apple has moved the detection of duplicate LC_RPATH from a depreciation warning to an error - I think for a security reason.

Thus nixpkgs builds have to be fixed - 

First the libgccgit build and then it can be seen if the Emacs build needs to be changed.
