From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter notebook package is broken and service does not work
Date: Wed, 11 Dec 2024 14:21:25 +0000
Message-ID: <355046.c2536137107@nixpkgs.nixlore.dev>
In-Reply-To: <355046@nixpkgs.nixlore.dev>
References: <355046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355046#issuecomment-2536137107
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here. Also using the provided service

Edit:

@JohnRTitor I have been able to get it running with the following config:

```
    package = pkgs.python3.withPackages (
      ps: with ps; [
        jupyter
      ]
    );
    command = "jupyter notebook";

```
