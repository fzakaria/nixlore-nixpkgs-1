From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: oterm 0.2.7 on unstable
Date: Fri, 10 May 2024 11:54:20 +0000
Message-ID: <310563.c2104477627@nixpkgs.nixlore.dev>
In-Reply-To: <310563@nixpkgs.nixlore.dev>
References: <310563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310563#issuecomment-2104477627
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a quick way to fix it:

```
postPatch = ''
  substituteInPlace pyproject.toml \
    --replace 'typer = "^0.9.0"' 'typer = "^0.12.0"'
'';
```
