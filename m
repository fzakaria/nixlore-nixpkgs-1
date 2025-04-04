From: "TessyJames28" <TessyJames28@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: procmail
Date: Fri, 04 Apr 2025 05:33:53 +0000
Message-ID: <384714.c2777600550@nixpkgs.nixlore.dev>
In-Reply-To: <384714@nixpkgs.nixlore.dev>
References: <384714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384714#issuecomment-2777600550
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If nix-build --check --keep-failed doesn't produce a .check, that indeed means the nondeterminism didn't trigger in your case.

Yes, no .check was generated

> Just to be sure it might be good to share the nixpkgs hash you're on. I'm on https://github.com/NixOS/nixpkgs/commit/2c8d3f48d33929642c1c12cd243df4cc7d2ce434 and I'm still seeing the nondeterminism.

I checked the hash with git rev-parse HEAD and I am on https://github.com/NixOS/nixpkgs/commit/190060a0647d91d82e425c0287759035312cc879.  I had to checkout to the master branch and fetched upstream which gave me this commit hash different from my last one which was on my last personal commit on arandr. Even with this hash above, I still didn't see nondeterminism after running it again. 

> Could you try building https://github.com/raboof/nixpkgs/tree/test-procmail-rb and sharing the result of nix-hash /nix/store/v3w114hb0q5k7hkizd9whkhayhcn0qcz-procmail-3.24? For me that results in b1fff516799b00156114711e32a4e444

I git cloned and build from your branch. The nix-hash for /nix/store/v3w114hb0q5k7hkizd9whkhayhcn0qcz-procmail-3.24 and it's the same b1fff516799b00156114711e32a4e444.

I can try to apply the patch and push to a branch so you can check if there's any difference on your end. Let me know. Thanks
