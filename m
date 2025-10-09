From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems trying to automate `cryptsetup-askpass` and ideas for improvement
Date: Thu, 09 Oct 2025 16:57:58 +0000
Message-ID: <296452.c3386728994@nixpkgs.nixlore.dev>
In-Reply-To: <296452@nixpkgs.nixlore.dev>
References: <296452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296452#issuecomment-3386728994
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could it automate like that way: (It does not work anymore like mentioned above.)
```console
$ echo my-password | ssh my-remote-server 'cat - <(echo -ne "\n") > /crypt-ramfs/passphrase'
```
Depending if classic stage 1 boot or systemd is used. But it's not really nice.
