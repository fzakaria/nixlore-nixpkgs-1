From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains-jdk: generates link to non-existing file
Date: Sun, 10 Dec 2023 16:12:09 +0000
Message-ID: <272884.c1849007667@nixpkgs.nixlore.dev>
In-Reply-To: <272884@nixpkgs.nixlore.dev>
References: <272884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272884#issuecomment-1849007667
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With some trial and error I was able to pin point the commit which broke it 73b4f7b939d0153e7c5d65314afe225a4d862532
That was merged in #259373

See here my build log
```console
> git reset --hard 73b4f7b939d0153e7c5d65314afe225a4d862532
HEAD is now at 73b4f7b939d0 jetbrains.jdk: 17.0.7-b829.16 -> 17.0.8-b1000.8
> nix build .#jetbrains.jdk
> file result/share/man 
result/share/man: broken symbolic link to ../lib/openjdk/man
> git reset --hard HEAD^
HEAD is now at de502c4d0ba9 Merge pull request #271872 from uninsane/pr-cross-vulkan-tools
> nix build .#jetbrains.jdk
> file result/share/man 
result/share/man: symbolic link to ../lib/openjdk/man
```
@GenericNerdyUsername
