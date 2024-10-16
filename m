From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Wed, 16 Oct 2024 19:23:19 +0000
Message-ID: <342140.c2417754041@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2417754041
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@glwbr Sorry for the late reply, I can  think of two possibilities:

1. You didn't apply the patch correctly, or you didn't at all. Now I'm sure it has [reached](https://nixpk.gs/pr-tracker.html?pr=342792) nixos-unstable, so can you update the channel and try again?

2. You did not unescape some of the characters that were considered special in the `environmentFile`. The format of `secretsFile` is now just `name=psk`, with absolutely no special processing of any kind. Just type the password as it is.
