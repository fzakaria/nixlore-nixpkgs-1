From: "liammcdermott" <liammcdermott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: `buildComposerProject2` does not work with Drupal projects
Date: Tue, 14 Jan 2025 17:09:27 +0000
Message-ID: <373626.c2590595378@nixpkgs.nixlore.dev>
In-Reply-To: <373626@nixpkgs.nixlore.dev>
References: <373626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373626#issuecomment-2590595378
X-GitHub-Login: liammcdermott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for looking into this drupol!

> can you share you nix file too?

Not sure whether I'm missing something, but `nix build` builds the flake specified in the _Steps to reproduce_ (see in the list of steps is a `nix flake init`). To make this easy to reproduce, I used a blank flake, then the code block after _'Change the flake outputs to look something like this:'_ is the only change I made to that flake.

> The builder `buildComposerProject2` is only made when you don't have the `vendor` in your project. If I understand correctly, you're using `composer create-project` that does the creation of the `vendor` for you, therefore, using `buildComposerProject2` is a nonsense here.

I may be wrong, but the recommended Drupal `.gitignore` includes `vendor`, so I believe `vendor` won't be in the project when it's copied to the Nix store. So, `buildComposerProject2` would be appropriate here. Also, this example is simplified to make it easy to reproduce; in production we won't be running `composer install` or `composer create-project` then `nix build`, everything will be done through `nix build`.

Just for context: what I'm trying to do is package our internal Composer-based projects using Nix, so we can take advantage of Nix's features and host our client sites in a Nix-ish way.

Each site has a flake and is packaged using `nix build`. Since best-practice in Drupal (and Composer projects in general) is to not commit dependencies to the git repo, we need a Nix-ish way of grabbing Composer dependencies while building. I thought that `buildComposerProject` and `buildComposerProject2` would be the best way to achieve this, but maybe that's wrong?
