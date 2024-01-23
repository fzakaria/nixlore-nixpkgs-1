From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop fails to launch
Date: Tue, 23 Jan 2024 11:20:57 +0000
Message-ID: <283144.c1905832832@nixpkgs.nixlore.dev>
In-Reply-To: <283144@nixpkgs.nixlore.dev>
References: <283144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283144#issuecomment-1905832832
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some things to try:

1)
on the stuck (using 100% cpu) process, run

`strace -fp $(pgrep electron) > log`

leave this running for a few seconds.
verify that the log does not contain secrets and upload it somewhere.


2)

add an overlay like this one:
`nixpkgs.overlays = [(final: prev: { electron = final.electron-bin; })];`
and try if the issue is present there as well
