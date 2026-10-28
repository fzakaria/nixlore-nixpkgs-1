From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: <nix + flake newbie> `prettier` cannot find a plugin installed
Date: Wed, 28 Oct 2026 13:21:41 +0000
Message-ID: <341798.c6470105772@nixpkgs.nixlore.dev>
In-Reply-To: <341798@nixpkgs.nixlore.dev>
References: <341798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341798#issuecomment-6470105772
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things have changed a bit since this issue was created. You can now override the package to populate a [`plugins` argument](https://github.com/NixOS/nixpkgs/blob/31ecbaca1bdefa45dffc409f0250bd8039ea0010/pkgs/by-name/pr/prettier/package.nix#L13) listing the [relevant packages](https://search.nixos.org/packages?channel=unstable&query=prettier-plugin):
```
❯ nix-shell --packages prettier --run 'prettier --help | grep -C3 tailwind'
[no output]
❯ nix-shell --packages 'prettier.override {plugins = [pkgs.prettier-plugin-tailwindcss];}' --run 'prettier --help | grep -C3 tailwind'
                           Defaults to false.
  --tab-width <int>        Number of spaces per indentation level.
                           Defaults to 2.
  --tailwind-attributes <string>
                           List of attributes/props that contain sortable Tailwind classes
                           Defaults to [].
  --tailwind-config <string>
                           Path to Tailwind configuration file
  --tailwind-entry-point <string>
                           Path to the CSS entrypoint in your Tailwind project (v4+)
  --tailwind-functions <string>
                           List of functions and tagged templates that contain sortable Tailwind classes
                           Defaults to [].
  --tailwind-package-name <string>
                           The package name to use when loading Tailwind CSS
                           Defaults to tailwindcss.
  --tailwind-preserve-duplicates
                           Preserve duplicate classes inside a class list when sorting
                           Defaults to false.
  --tailwind-preserve-whitespace
                           Preserve whitespace around Tailwind classes when sorting
                           Defaults to false.
  --tailwind-stylesheet <string>
                           Path to the CSS stylesheet in your Tailwind project (v4+)
  --trailing-comma <all|es5|none>
                           Print trailing commas wherever possible when multi-line.
```
