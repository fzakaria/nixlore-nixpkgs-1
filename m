From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?descent3:_Wrapper_package_probably_isn=E2=80=99t_needed_at_this?= =?utf-8?q?_point?=
Date: Fri, 09 May 2025 10:58:10 +0000
Message-ID: <405539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405539
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message for 4c5768f0bcafe2975cbe4fa7c6c65c559018a54f says:

<blockquote><pre>descent3: init at 1.5.0-beta-unstable-2024-10-29&NewLine;&NewLine;By default, Descent 3 will only look for game files in the current&NewLine;working directory. In order to function properly, Descent 3 needs to&NewLine;look for some of its files in the Nix store. This commit creates a&NewLine;wrapper around the main Descent3 executable that automatically looks in&NewLine;the correct path in the Nix store.&NewLine;&NewLine;Hopefully, this wrapper will only exist temporarily. I have an&NewLine;unfinished Descent 3 pull request that adds a DEFAULT_ADDITIONAL_DIRS&NewLine;CMake option [1]. Once I can finish that pull request&NewLine;(DescentDevelopers/Descent3#623 needs to get merged first), we’ll be&NewLine;able to get rid of this wrapper and use DEFAULT_ADDITIONAL_DIRS instead.&NewLine;Additionally, if DescentDevelopers/Descent3#628 gets merged first, then&NewLine;that pull request will also probably make this wrapper unnecessary.&NewLine;&NewLine;[1]: &lt;https://github.com/DescentDevelopers/Descent3/pull/471&gt;</pre></blockquote>

At this point, [the “unfinished Descent 3 pull request that adds a DEFAULT\_ADDITIONAL\_DIRS CMake option” has been finished and merged](https://github.com/DescentDevelopers/Descent3/pull/659). DescentDevelopers/Descent3#628 has also been merged. As long as there aren’t any unexpected problems, this means that the `descent3` wrapper package can be removed and that the `descent3-unwrapped` package can be renamed to `descent3`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405539
