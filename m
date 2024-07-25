From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Seclists: not able to extract archived resources as rockyou.txt
Date: Thu, 25 Jul 2024 13:39:27 +0000
Message-ID: <329862.c2250349084@nixpkgs.nixlore.dev>
In-Reply-To: <329862@nixpkgs.nixlore.dev>
References: <329862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329862#issuecomment-2250349084
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for the same source repository

Not sure what you mean by this.

SecLists is a "list aggregator", and we don't have control over what it adds or not: We don't know if it will keep the `rockyou` list, and the package doesn't allow any granular picking of the lists.

I don't see the harm of having `rockyou` being standalone. Even more: I would rather have the ability to get `rockyou`  (134MB) without all the other lists that `seclists` are providing (2GB).

FYI, we added security lists to be used with the `wordlist` package. See #104712 for historical reference, and #260240.


Concerning the topic of the issue, you are welcome to add the archive extraction steps to the `seclists` package: https://github.com/nixos/nixpkgs/blob/master/pkgs/by-name/se/seclists/package.nix#L17-L25 .
However, be mindful: the package already takes 2GB of space on disk. Extracting everything will probably make the whole package balloon.
Probably you can rework the package to make extraction optional, and maybe even granular (allow user to only extract lists of their choice, instead of everything).
If we had this, I guess we could get rid of the `rockyou` package.
