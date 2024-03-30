From: "steinuil" <steinuil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.psd-tools: fixed build
Date: Sat, 30 Mar 2024 12:33:03 +0000
Message-ID: <299993.c2028039497@nixpkgs.nixlore.dev>
In-Reply-To: <299993@nixpkgs.nixlore.dev>
References: <299993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299993#issuecomment-2028039497
X-GitHub-Login: steinuil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The build failures on Python 3.12 are due to aggdraw not supporting 3.12 at all, it's using some deprecated C APIs that were removed in 3.12. Considering that the only package that uses aggdraw and psd-tools in nixpkgs is Hydrus and Hydrus is pinned to 3.11 I don't think it's going to be an issue.~~

Edit: looks like aggdraw added support for Python 3.12 in a recent release and needs to be updated to fix building psd-tools on 3.12.

[Build logs for python312Packages.aggdraw](https://gist.github.com/steinuil/b0a0e4ec4cef0663d5214de33edc4ad8#file-aggdraw-txt)
