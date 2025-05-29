From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tribler: add StartupWMClass for .desktop file
Date: Thu, 29 May 2025 15:06:33 +0000
Message-ID: <412108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412108
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates - the `$out/share/applications/org.tribler.Tribler.desktop` file to add: `StartupWMClass=Tribler`

I use Gnome DE and for a while now it has bugged me that the icon for Tribler in the dash/panel when the program is running was the system default gear icon.

I poked around and found that Gnome uses the [Application ID](https://developer.gnome.org/documentation/tutorials/application-id.html) to determine what to show as the icon in this case.

I used `alt+F2` to pull up the run command window, then ran `lg` and found that gnome thinks the Tribler Application_Id is just "Tribler".

So I tested adding the StartWMClass to the .desktop file and found that it fixes the issue.

I have attached a couple of screenshots showing how it looks on my system with and without the change.

[I put in a PR on the upstream](https://github.com/Tribler/tribler/pull/8614) to address it at that level, but I don't know what their cadence for releases are, so I figured I'd add the fix here as well.

## Things done

- Built on platform(s)
  - [x ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`

Tested, as applicable:
- [x ] Tested basic functionality of all binary files (usually in `./result/bin/`)

- [x ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/412108
base-commit: c8d9d38e94c4e484b15e30ae32bd3b0b0afc6003
