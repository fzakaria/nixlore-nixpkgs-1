From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexText: does not work with Inkscape
Date: Mon, 25 Dec 2023 23:52:06 +0000
Message-ID: <270509.c1869155965@nixpkgs.nixlore.dev>
In-Reply-To: <270509@nixpkgs.nixlore.dev>
References: <270509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270509#issuecomment-1869155965
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > sorry for the ping again
> 
> No worries about the ping! Unfortunately the errors you found in ~/.config/inkscape/extension-errors.log don't seem to be related to TexText. The errors from the builtin formula extension don't immediately give me anything to go on either.

I was able to identify two problems that are (most likely) causing the issue. The first is the python bindings for gobject-introspection that were missing. I submitted a PR for this one https://github.com/NixOS/nixpkgs/pull/276812 and now at least the extension window opens when I click on it. The second is related to Inkscape throwing a segmentation fault when trying to use the extension. I opened an issue here https://github.com/NixOS/nixpkgs/issues/276811. I don't know what's causing it though.

Hopefully we can figure this out.

EDIT: Please ignore the first issue. For the second one, there seem to be a fix on the way. I will close this issue if it resolves it.
