From: "coffeeispower" <coffeeispower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: `buildComposerProject2` does not work with Drupal projects
Date: Fri, 17 Jan 2025 16:12:41 +0000
Message-ID: <373626.c2598699513@nixpkgs.nixlore.dev>
In-Reply-To: <373626@nixpkgs.nixlore.dev>
References: <373626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373626#issuecomment-2598699513
X-GitHub-Login: coffeeispower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also having this problem on nix os 24.11: https://github.com/coffeeispower/my-drupal-site

You can build the default package to reproduce the issue:
```sh
my-drupal-site on  main [$] via 🐘 v8.3.15 via ❄️  impure (nix-shell-env) took 2m14s 
❯ nix build .#packages.x86_64-linux.default

my-drupal-site on  main [$?] via 🐘 v8.3.15 via ❄️  impure (nix-shell-env) took 8s 
❯ ls result/share/php/my-drupal-site/web/modules/contrib
Error: nu::shell::directory_not_found

  × Directory not found
   ╭─[entry #101:1:4]
 1 │ ls result/share/php/my-drupal-site/web/modules/contrib
   ·    ─────────────────────────┬─────────────────────────
   ·                             ╰── directory not found
   ╰────
  help: /home/tiago/my-drupal-site/result/share/php/my-drupal-site/web/modules/contrib does not exist


my-drupal-site on  main [$?] via 🐘 v8.3.15 via ❄️  impure (nix-shell-env) 
❯ 
```
