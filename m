From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyqt6: 6.5.2 -> 6.6.0
Date: Tue, 21 Nov 2023 00:47:13 +0000
Message-ID: <264877.c1820037653@nixpkgs.nixlore.dev>
In-Reply-To: <264877@nixpkgs.nixlore.dev>
References: <264877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264877#issuecomment-1820037653
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then the actual issue we have is that the dependency is leaking out from ffado's bin output, and that's what I'd prefer to see addressed. I'll take a look tomorrow morning.

Yes, and that is the issue being addressed here. At least by default. The mixer is a GUI program which uses pyqt5. So if we leave it on by default, then any package that uses ffado will have pyqt5 in their runtime closure. Since pyqt5 is need by the ffado mixer at runtime, the only way not to leak is is to disable it entirely. Also updated OP with clearer language (hopefully)
