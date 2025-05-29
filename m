From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libqalculate: add wayland support with dependent gnuplot
Date: Thu, 29 May 2025 14:31:26 +0000
Message-ID: <411795.c2919591352@nixpkgs.nixlore.dev>
In-Reply-To: <411795@nixpkgs.nixlore.dev>
References: <411795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411795#issuecomment-2919591352
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice issue! You are correct to notice that:

https://github.com/NixOS/nixpkgs/blob/458f45cef08031ee48bbe358137b45e0e7478695/pkgs/by-name/li/libqalculate/package.nix#L66-L68

I noticed also that `gnuplot` has lot's of `with` switches which TBH I didn't understand the logic of them fully. Particularly, this is incorrect (at least nowadays):

https://github.com/NixOS/nixpkgs/blob/458f45cef08031ee48bbe358137b45e0e7478695/pkgs/tools/graphics/gnuplot/default.nix#L37-L41

I personally don't experience the issue you describe where `plot` doesn't work, because I use GNOME and it retains support X as of nowadays.

The question here is actually more general - should the `gnuplot` derivation by default provide a `gnuplot` binary that uses Wayland via Qt (should we push modernity beyond upstream's intentions?), and binary in a path like `gnuplot-x` perhaps should behave as the `gnuplot` Nixpkgs binary?

I'm not sure what would be the proper solution.

Also, I was thinking, maybe the `libqalculate/Calculator-plot.cc` substitution quoted above simply shouldn't be forced on everyone else? We might be able to think of a slightly more imperative setup that would allow everyone to be happy, without making users like you build all of the dependency chain from `gnuplot` to `qalculate-{qt,gtk}`.
