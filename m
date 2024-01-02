From: "haskelious" <haskelious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: 20.1.1.720 -> 22.1std.2.922
Date: Tue, 02 Jan 2024 18:06:05 +0000
Message-ID: <277610.c1874367434@nixpkgs.nixlore.dev>
In-Reply-To: <277610@nixpkgs.nixlore.dev>
References: <277610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277610#issuecomment-1874367434
X-GitHub-Login: haskelious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the Help links do not manage to open the local web browser due to library errors. This is caused by the value of LD_LIBRARY_PATH in the environment used when quartus opens the browser. I do not know how to fix this in the package.
As a workaround, I used a custom script that contains
```
env LD_LIBRARY_PATH= xdg-open $*
```
and set the path to this script in Tools >> Options >> General >> Internet Connectivity >> Use custom web browser
