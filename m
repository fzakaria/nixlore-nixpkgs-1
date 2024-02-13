From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Tue, 13 Feb 2024 09:27:53 +0000
Message-ID: <285233.c1940896380@nixpkgs.nixlore.dev>
In-Reply-To: <285233@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#issuecomment-1940896380
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are they maybe not generating the `%PDF-x.y` header at the start of the file?

quite right: they have an additional metadata field _before_ the `%PDF-x.y` header. like this:
```pdf
%%E MEDIA: PDFOUT:<removed>
%PDF-1.3
```
if i add that extra `%%E ...` line to another, good pdf, that's enough to cause `file` to not identify the pdf even while `evince` opens it fine. i suppose i should check the issue tracker for `file` then.
