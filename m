From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: procmail
Date: Fri, 04 Apr 2025 09:27:04 +0000
Message-ID: <384714.c2778067676@nixpkgs.nixlore.dev>
In-Reply-To: <384714@nixpkgs.nixlore.dev>
References: <384714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384714#issuecomment-2778067676
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I checked the hash with git rev-parse HEAD and I am on [190060a](https://github.com/NixOS/nixpkgs/commit/190060a0647d91d82e425c0287759035312cc879). I had to checkout to the master branch and fetched upstream which gave me this commit hash different from my last one which was on my last personal commit on arandr. Even with this hash above, I still didn't see nondeterminism after running it again.

OK, I double-checked and it's unreproducible for me on that commit (I get af663c55205acacb8880c8606278af3f while upstream is f0130bc79da754829f936adc90f97e63)

> > Could you try building https://github.com/raboof/nixpkgs/tree/test-procmail-rb and sharing the result of nix-hash /nix/store/v3w114hb0q5k7hkizd9whkhayhcn0qcz-procmail-3.24? For me that results in b1fff516799b00156114711e32a4e444
> 
> I git cloned and build from your branch. The nix-hash for /nix/store/v3w114hb0q5k7hkizd9whkhayhcn0qcz-procmail-3.24 and it's the same b1fff516799b00156114711e32a4e444.

OK, that is interesting!

> I can try to apply the patch and push to a branch so you can check if there's any difference on your end. Let me know.

My branch already has the patch. Since the fact that we're getting the same result with that patch, perhaps it helps after all - I'll PR it (since it seems like an improvement anyway, I just didn't see a strong indication that it'd explain the difference in our case before)
