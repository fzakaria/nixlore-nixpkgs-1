From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: drop mailerUseSendmail option and use PROTOCOL as an indication instead
Date: Sat, 28 Jun 2025 17:47:40 +0000
Message-ID: <384582.c3015914390@nixpkgs.nixlore.dev>
In-Reply-To: <384582@nixpkgs.nixlore.dev>
References: <384582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384582#issuecomment-3015914390
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We are using a freeform submodule, so I don't think anything needs to be changed there or what did you have in mind?

No, it's fine. I was wrong. I thought using the example config might conflict with the added options in this PR.

It seems that `lib.types.enum` in `mailer.PROTOCOL` does not work. This variant does not cause error:
```
      "mailer" = {
        ENABLED = true;
        PROTOCOL = "sendmail-test";
      };
```
