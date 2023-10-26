From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-azure-cli
Date: Thu, 26 Oct 2023 17:42:58 +0000
Message-ID: <263510.c1781561121@nixpkgs.nixlore.dev>
In-Reply-To: <263510@nixpkgs.nixlore.dev>
References: <263510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263510#issuecomment-1781561121
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, changing python used to `python310` seems to fix the build:

```
azure-cli = super.azure-cli.override {
 python3 = super.python310;
};
```
