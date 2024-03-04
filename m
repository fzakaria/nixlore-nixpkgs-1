From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zsh` autocompletion for `awscli2` is unable to be autoloaded
Date: Mon, 04 Mar 2024 21:17:17 +0000
Message-ID: <275770.c1977471765@nixpkgs.nixlore.dev>
In-Reply-To: <275770@nixpkgs.nixlore.dev>
References: <275770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275770#issuecomment-1977471765
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I add the following workaround to my _~/.zshrc_ file:
```shell
if command -v aws > /dev/null 2>&1; then
  for p in ${(ps. .)NIX_PROFILES}; do
    f="${p}/share/zsh/site-functions/_aws"
    if [ -r "${f}" ]; then
      source "${f}"
      break
    fi
  done
fi
```
I agree that this should not be necessary, though.
