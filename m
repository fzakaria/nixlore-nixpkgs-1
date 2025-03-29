From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/firefox: support multiple packages
Date: Sat, 29 Mar 2025 22:57:52 +0000
Message-ID: <394456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394456
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed librewolf with the firefox module, something that can simply be written as:
`
firefox = {
enable = true;
package = pkgs.librewolf;
};
`
However, the only places you would get the extention, is firefox itself, and librewolf, I suggest you rename the package to packages, and make it a list, so it can look like this:
`
firefox = {
enable = true;
packages = [ pkgs.librewolf pkgs.floorp ];
};
`
Not floorp or librewolf directly, but of course it will enable users to add extensions to multiple different forks of firefox.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394456
