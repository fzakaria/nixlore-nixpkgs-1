From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.gradle cannot be used as Gradle distribution in IntelliJ IDEs
Date: Thu, 18 Jan 2024 15:20:41 +0000
Message-ID: <281637.c1898683867@nixpkgs.nixlore.dev>
In-Reply-To: <281637@nixpkgs.nixlore.dev>
References: <281637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281637#issuecomment-1898683867
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason for placing the JARs in `lib/gradle` is that, when you add Gradle to your `environment.systemPackages`, the contents of its `lib` directory are linked to the global `lib` of the current system. Specifically, you’d find symlink `slf4j-api-1.7.30.jar` (among others) directly in `/run/current-system/sw/lib`. That might be mostly fine if there are no conflicts, but it’s kind of like installing the Gradle’s libraries directly to `/usr/lib` in a more traditional FHS-based distro.

Instead of using the store path directly, you could tell the IDE to use:
 - `/run/current-system/sw/lib/gradle/lib` if installed via `environment.systemPackages`,
 - `/etc/profiles/<your-username>/lib/gradle/lib` if installed via `users.users.<your-username>.packages` or
 - `~/.nix-profile/lib/gradle/lib` or `~/.local/state/nix/profile/lib/gradle/lib` if installed via `nix-env` or `nix profile`
as path to Gradle.

Using one of those also means that you won’t need to update the installation location if the hash changes and you run a garbage collection.
