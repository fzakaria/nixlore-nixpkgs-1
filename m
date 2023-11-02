From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: fix static paths when not using dynamic parts
Date: Thu, 02 Nov 2023 16:15:11 +0000
Message-ID: <264849.c1791046294@nixpkgs.nixlore.dev>
In-Reply-To: <264849@nixpkgs.nixlore.dev>
References: <264849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264849#issuecomment-1791046294
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wrong and edited the comment.

Patrick Steinhardt ***@***.***> schrieb am Do., 2. Nov. 2023,
12:59:

> On Wed, Nov 01, 2023 at 02:11:53PM -0700, Robert Obryk wrote:
> > > related?
> >
> > Yes.
> >
> > Please note that this PR would silently break the functionality of
> > providing both dynamic and static paths.
>
> Does it? I think it shouldn't, as we now conditionally either:
>
> - Use the static file from the Nix store in case no dynamic paths
> are requested.
>
> - Or we keep on concatenating both static and dynamic paths to the
> temporary file in case they have been requested.
>
> I thought the testcase for "remote-from-file-backup" would exercise this
> logic, as it has both static and dynamic paths configured. But I realize
> that we only verify whether that job produces a snapshot, we don't
> verify that the created snapshot contains all expected paths.
>
> I'll amend that testcase to verify that things do continue to work
> alright once I get to it.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/264849#issuecomment-1790597925>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AALHHI7DGDGSFZ5MO2NGGUDYCODKLAVCNFSM6AAAAAA6ZUJBNGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTOOJQGU4TOOJSGU>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
