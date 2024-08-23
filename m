From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-08-23
Date: Fri, 23 Aug 2024 22:31:59 +0000
Message-ID: <336718.c2307887576@nixpkgs.nixlore.dev>
In-Reply-To: <336718@nixpkgs.nixlore.dev>
References: <336718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336718#issuecomment-2307887576
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it's a regression: meson cross compilations are failing with:
```
       > ERROR: Malformed value in machine file variable 'exe_wrapper': Expecting eof got id.
```
And quoting the variable fixes that.

And according to https://mesonbuild.com/Machine-files.html#data-types
```
A string is specified single quoted
```
So we were doing it wrong.
