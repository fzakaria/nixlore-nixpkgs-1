From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `wpa_supplicant.conf` isn't being generated correctly when password contains `&`
Date: Tue, 09 Jan 2024 12:34:19 +0000
Message-ID: <279803.c1882992440@nixpkgs.nixlore.dev>
In-Reply-To: <279803@nixpkgs.nixlore.dev>
References: <279803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279803#issuecomment-1882992440
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like a missed a metacharacter:

> An & in the replacement text is replaced with the text that was actually
> matched. Use \& to get a literal &. (This must be typed as "\\&"; see
> https://www.gnu.org/software/gawk/manual/html_node/Gory-Details.html#Gory-Details
> for a fuller discussion of the rules for ampersands and backslashes in the
> replacement text of sub(), gsub(), and gensub().)

I don't know if escaping it as `\\&` works, or it interacts somehow with other systemd/shell/nix metacharacters. I lost counts of how many level of escaping we are in.

I hope to get rid of all of this nonsense with https://github.com/NixOS/nixpkgs/pull/180872, but next release of wpa_supplicant is taking forever.
