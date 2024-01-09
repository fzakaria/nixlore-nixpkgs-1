From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ebpf-usb python application
Date: Tue, 09 Jan 2024 05:28:21 +0000
Message-ID: <279488.r1810418869@nixpkgs.nixlore.dev>
In-Reply-To: <279488@nixpkgs.nixlore.dev>
References: <279488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279488#pullrequestreview-1810418869
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So pythonWrapPrograms should wrap the python script. it seems that it doesn't due to the shebang having extra args, so we can remove them using `subsittueInPlace` in the installPhase and then the script will get wrapped.
