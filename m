From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asciinema_3: Please add man page
Date: Thu, 19 Jun 2025 10:49:29 +0000
Message-ID: <417852.c2987631395@nixpkgs.nixlore.dev>
In-Reply-To: <417852@nixpkgs.nixlore.dev>
References: <417852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417852#issuecomment-2987631395
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is pretty much a 1 line change in the build process:
`env."ASCIINEMA_GEN_DIR" = "./gendir"`
And a few lines in the post install along the lines of:
```
installManPage gendir/man/*

installShellCompletion --cmd ${pname} \
  gendir/completion/${pname}.{bash,fish} \
  --zsh gendir/completion/_${pname}
```
