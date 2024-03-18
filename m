From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setup.sh is not compatible with bash 3.x anymore
Date: Mon, 18 Mar 2024 17:35:01 +0000
Message-ID: <296936.c2004537709@nixpkgs.nixlore.dev>
In-Reply-To: <296936@nixpkgs.nixlore.dev>
References: <296936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296936#issuecomment-2004537709
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, would you look at that.

`setup.sh` already has pretty much that exact check at the top:

```
if [[ -n "${BASH_VERSINFO-}" && "${BASH_VERSINFO-}" -lt 4 ]]; then
    echo "Detected Bash version that isn't supported by Nixpkgs (${BASH_VERSION})"
    echo "Please install Bash 4 or greater to continue."
    exit 1
fi
```

The issue is that `nix print-dev-env` doesn't include it. So I guess nixpkgs can't do anything here.
