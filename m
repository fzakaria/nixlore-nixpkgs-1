From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: `buildComposerProject2` does not work with Drupal projects
Date: Tue, 14 Jan 2025 07:50:39 +0000
Message-ID: <373626.c2589236891@nixpkgs.nixlore.dev>
In-Reply-To: <373626@nixpkgs.nixlore.dev>
References: <373626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373626#issuecomment-2589236891
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that you're running nix build, can you share you nix file too?
I have the feeling that the issue is not really related to nix here.

The builder `buildComposerProject2` is only made when you don't have the `vendor` in your project. If I understand correctly, you're using `composer create-project` that does the creation of the `vendor` for you, therefore, using `buildComposerProject2` is a nonsense here.
