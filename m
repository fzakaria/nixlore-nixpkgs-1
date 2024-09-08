From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid storing secret API keys in nix store in oink module
Date: Sun, 08 Sep 2024 19:40:59 +0000
Message-ID: <340376.c2336801217@nixpkgs.nixlore.dev>
In-Reply-To: <340376@nixpkgs.nixlore.dev>
References: <340376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340376#issuecomment-2336801217
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not against environment variables but I don't understand the safety benefits over the existing implementation.

The issue got opened here, because this is especially a problem for us.
The nix store is public, if configuration files end up there, they are world readable.

The user experience we want to provide is for people to be able to edit their configuration, without exposing their secret keys. Security and usability are very much linked.

If you allow secrets to be loaded through environment variables your users get the option to benefit from the added security on all distributions - not just NixOS.

There are still more benefits that touch usability and security that I did not explicitly go in here.

Thank you for being curious, reaching out and trying to understand our problems.
