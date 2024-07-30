From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Discussion] Should "unused code" that are "useful" in a file be removed (or commented out)?
Date: Tue, 30 Jul 2024 13:18:21 +0000
Message-ID: <331085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331085
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Case 1. unused with in maintainer list

Removing `with lib.maintainers; [ ]` because nixf-tidy complaints about `with` being unused. https://github.com/NixOS/nixpkgs/pull/330664

Opposed view: https://github.com/NixOS/nixpkgs/pull/330664#issuecomment-2257831726 A package should have maintainers. A package that does not have a maintainer is a special case. Keeping this `with` can help reduce diff.

Supporting view: https://github.com/NixOS/nixpkgs/pull/330232#issuecomment-2254546850 An exception should not be made here, it would make the rule unnecessarily complex.

### Case 2. Unused helper functions in files for enumeration

In an enumerated file, a function that may be used needs to be removed or commented out because there is no use case for the time being, in order to pass nixf-tidy's check. https://github.com/NixOS/nixpkgs/pull/331017/files

Opposed view: Not being used is temporary, being used is normal, and the placed function has a documentation functionality.

### Case 3. Unused argument in commonly used builder function

Arguments such as `pname`, `version`, `src` are not used directly, but are passed in as `{ ... }@args` and `args` is further passed to underlying builder function. `nixf-tidy` suggests these arguments should be deleted. https://github.com/NixOS/nixpkgs/pull/330589

Opposed view: They can capture missing arguments as early as possible, and have certain documentation functionality, because this information can be obtained using `functionArgs`.

Supporting view: https://github.com/NixOS/nixpkgs/pull/330589#issuecomment-2254520334 They can cause problems, such as making arguments with a default value to be actually undefined ([example][1]: in `doInstallCheck = attrs.doCheck or true;`, `doInstallCheck` is `true` if `doCheck` is not passed as an argument, even if `doCheck` defaults to `false`); there are better ways to write them; `functionArgs` is not good documentation and should be replaced by doc-comments in the future.

CC @inclyc @SuperSandro2000 @AndersonTorres @piegamesde @Mic92 @mweinelt @jian-lin 

[1]: https://github.com/NixOS/nixpkgs/pull/308377#issue-2274256555

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331085
