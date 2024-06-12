From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: fix check without qt
Date: Wed, 12 Jun 2024 20:18:03 +0000
Message-ID: <303916.c2163827309@nixpkgs.nixlore.dev>
In-Reply-To: <303916@nixpkgs.nixlore.dev>
References: <303916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303916#issuecomment-2163827309
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Resolves the following build error:

Could it be because of this:

```
checkInputs = with python.pkgs; lib.optionals enableQt [
    pyqt6
];
```

This should be `nativeCheckInputs`.
