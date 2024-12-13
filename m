From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: default kTLS to on, disable sendfile when http2 is used to avoid performance regressions
Date: Fri, 13 Dec 2024 08:28:16 +0000
Message-ID: <309392.r2501701660@nixpkgs.nixlore.dev>
In-Reply-To: <309392@nixpkgs.nixlore.dev>
References: <309392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309392#pullrequestreview-2501701660
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note, that when using sendfile, the download speed of files via the HTTP/2 protocol decreases.

I found a relevant [ML thread](https://mailman.nginx.org/pipermail/nginx-devel/2021-December/014600.html): ([1](https://mailman.nginx.org/pipermail/nginx-devel/2021-December/014601.html))
> That's expected, because of HTTP/2 framing.  Unfortunately, HTTP/2 
isn't designed to work with sendfile(), and sending large files 
over HTTP/2 require a lot of sendfile() syscalls.  In general, for 
HTTP/2 it is better to keep sendfile() disabled.
