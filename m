From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python packages updates
Date: Tue, 26 Mar 2024 15:26:50 +0000
Message-ID: <298486.c2020743282@nixpkgs.nixlore.dev>
In-Reply-To: <298486@nixpkgs.nixlore.dev>
References: <298486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298486#issuecomment-2020743282
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that unwrapped Python is called somewhere. It may work if you explicitly set PYTHONPATH.

```
  makeWrapperArgs = [
    "--prefix PYTHONPATH : ${python3.pkgs.makePythonPath propagatedBuildInputs}"
  ];
```
