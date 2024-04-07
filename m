From: "vpochapuis" <vpochapuis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldproxy: init at 0.31.4
Date: Sun, 07 Apr 2024 04:34:27 +0000
Message-ID: <301890.c2041307079@nixpkgs.nixlore.dev>
In-Reply-To: <301890@nixpkgs.nixlore.dev>
References: <301890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301890#issuecomment-2041307079
X-GitHub-Login: vpochapuis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Now i am wondering why importing the package on my other project and shell worked. Is it due to the hash being the same as the one i used during my previous tests?
> 
> Yes exactly. The `src` attributes are called "fixed-output derivations" where internet access is allowed when building them, but the hash you specify must match the contents you get after it finishes building. If you build such a derivation with a certain hash, and then change for instance the `version` attribute of the `src` without changing the `hash`, your `/nix/store` contains a copy of the hash of the original version, and Nix won't by itself be able to guess that perhaps the hash is wrong. Then you experience that everything is fine when in fact someone else trying to build your package will experience a hash mismatch, like you can observe now in CI:
> 
> https://github.com/NixOS/nixpkgs/pull/301890/checks?check_run_id=23528147572
> 
> There are number of ways to verify your hashes are correct. One of them is:
> 
> ```
> nix-build -A ldproxy.src --check
> ```
> 
> Or, simply set an empty hash, run `nix-build -A ldproxy` and with the editor still open verify you get the same hash.

Thank you very much for this thorough explanation its very clear!
I will try my best to better verify this kind of issues in the future.
