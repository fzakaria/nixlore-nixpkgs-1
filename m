From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Avoid top-level `with` in `lib/tests/misc.nix`
Date: Tue, 12 Mar 2024 14:52:26 +0000
Message-ID: <295158.c1991838707@nixpkgs.nixlore.dev>
In-Reply-To: <295158@nixpkgs.nixlore.dev>
References: <295158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295158#issuecomment-1991838707
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We don't have a good alternative other than making roughly 5% of the file a gigantic list?

This file, due to being a test of `lib`, isn't really representative of most users, who want one to ten things from lib. The list is also saying that the test likely could be split up into multiple files in order to be more specific about the things it's testing -- as the name suggests, `misc` is _everything_.

But yeah. While there are other ways of styling this code to not be so incredibly vertical, I think this is a net win across the entire codebase, if a little longer in this file specifically. Note that the other way avoid `with` is to change every use site (so `thing` turns into `lib.thing`), which would changed close to 90% of this file.
