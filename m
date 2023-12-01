From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotdl: 4.2.1 -> 4.2.2
Date: Fri, 01 Dec 2023 04:20:11 +0000
Message-ID: <270548.r1758977712@nixpkgs.nixlore.dev>
In-Reply-To: <270548@nixpkgs.nixlore.dev>
References: <270548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270548#pullrequestreview-1758977712
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM --  i do not have a spotify account so only ran nix review and played around with the tests a tad.

Result of `nixpkgs-review pr 270548` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- spotdl
- spotdl.dist

i was able to get the `test/types` tests to run if i add `"-m" "'not vcr'"` to `pytestFlagsArray`, but then in the [INSTALL](https://github.com/spotDL/spotify-downloader/tree/v4.2.2/tests#enable-network-communication) it seems like vcr should mock functions so network access is not needed in the first place, anyway, seems like using `-m "not vcr"` could disable properly mocked tests so doesn't seem better than just ignoring test/types.

Reviewed-by: ghost <ghost@users.noreply.github.com>
