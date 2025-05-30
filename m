From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib/modules: mergeDefaultOption and similar are badly named
Date: Fri, 30 May 2025 13:14:08 +0000
Message-ID: <412340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412340
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The function `mergeDefaultOption` is badly named. It wasn't really touched since 12 years it appears.
There are functions in options.nix that i think would belong to the same family. All of them should be renamed, to match the module systems structure of today. Using option in the name is misleading, especially as the module system has grown more structured over time.

My concerns about the current function: 

- "Default" might be read as referring to the option's default value, not the strategy
- Could imply merging the "default" field of multiple definitions
- Doesn't take an option as function argument, nor does it return one.
- Might confuse readers unfamiliar with module system internals.

Family:

- mergeOneOption (alias of mergeUniqueOption)
- mergeUniqueOption 
- mergeEqualOption
- mergeDefaultOption

None of them take or return a value where `isOption` would return `true` thus these shouldn't have `option` in their name. All of them operate on `definitions` they don't perform `option`-merging which is completely different from `definition`-merging. 

Renaming suggestions:

- mergeOneOption -> mergeSingleDef / mergeOneDef 
- mergeUniqueOption -> mergeUniqueDefs 
- mergeEqualOption -> mergeEqualValueDefs 
- mergeDefaultOption -> mergeAutoDefs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412340
